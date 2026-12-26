// Parenthesized origin tags are part of persisted accessory and condo keys.
// Use this only for rendering and search, never for selection or serialization.
export function stppLabel(label: string): string {
  return label?.replace(/\(splurt\b/gi, '(STPP');
}
