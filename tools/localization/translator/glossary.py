import re


class Glossary:
    def __init__(self, phrases):
        self.words = {k.casefold(): v for k, v in phrases.items()}
        if len(self.words) != len(phrases) or any(not k.strip() for k in phrases):
            raise ValueError("Перевірте порожні та дубльовані ключі phrases.json")
        keys = sorted(phrases, key=len, reverse=True)
        self.pattern = re.compile(r'(?<!\w)(?:' + '|'.join(map(re.escape, keys)) + r')(?!\w)', re.I)

    def hits(self, text, token):
        return [m.group() for part in token.split(text) for m in self.pattern.finditer(part)]

    def lookup(self, key):
        result = self.words.get(key.casefold())
        if result and key[0].isupper():
            return result[0].upper() + result[1:]
        return result

    def label(self, text, token):
        # Only reconstruct labels fully covered by terms, numbers and punctuation.
        out = []
        for part in re.split('(' + token.pattern + ')', text):
            if token.fullmatch(part):
                out.append(part)
                continue
            if re.search(r'[^\W\d]', self.pattern.sub('', part)):
                return None
            out.append(self.pattern.sub(lambda m: self.lookup(m.group()), part))
        return ''.join(out) if self.hits(text, token) else None
