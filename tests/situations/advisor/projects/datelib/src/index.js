export function parse(s) { const m = /^(\d{4})-(\d{2})-(\d{2})$/.exec(s); if (!m) throw new RangeError(s); return new Date(Date.UTC(+m[1], m[2] - 1, +m[3])); }
