// Read source text as data. Do not load game modules or run JSX.
const fs = require('node:fs');
const ts = require(require.resolve('typescript', {paths: [process.cwd() + '/tgui']}));
const result = { entries: [], labels: {}, descriptions: {} };
const props = new Set(['title', 'label', 'tooltip', 'placeholder', 'content', 'confirmContent', 'aria-label', 'alt', 'description', 'helpText', 'emptyText', 'buttonText']);
for (const [path, source] of JSON.parse(fs.readFileSync(0, 'utf8'))) {
  const file = ts.createSourceFile(path, source, ts.ScriptTarget.Latest, true);
  function emit(node, text) {
    if (text.trim()) result.entries.push([path, file.getLineAndCharacterOfPosition(node.getStart(file)).line + 1, text]);
  }
  function literal(node) {
    if (!node) return;
    if (ts.isStringLiteralLike(node)) emit(node, node.text);
    else if (ts.isConditionalExpression(node)) {
      literal(node.whenTrue);
      literal(node.whenFalse);
    } else if (ts.isTemplateExpression(node)) {
      emit(node, node.head.text + node.templateSpans.map((s,i) => '{#' + i + '}' + s.literal.text).join(''));
    }
  }
  function visit(n) {
    if (path.endsWith('/adminUk.ts') && ts.isVariableDeclaration(n) &&
        ['labels', 'descriptions'].includes(n.name.text) && ts.isObjectLiteralExpression(n.initializer)) {
      for (const p of n.initializer.properties) result[n.name.text][p.name.text] = p.initializer.text;
    }
    if (ts.isJsxText(n)) emit(n, n.text);
    if (ts.isJsxAttribute(n) && props.has(n.name.getText(file)) && n.initializer) {
      literal(ts.isJsxExpression(n.initializer) ? n.initializer.expression : n.initializer);
    }
    if (ts.isJsxExpression(n) && !ts.isJsxAttribute(n.parent)) literal(n.expression);
    if (ts.isPropertyAssignment(n) && ['title','label','tooltip','description','displayText','placeholder'].includes(n.name.text)) literal(n.initializer);
    ts.forEachChild(n, visit);
  }
  visit(file);
}
process.stdout.write(JSON.stringify(result));
