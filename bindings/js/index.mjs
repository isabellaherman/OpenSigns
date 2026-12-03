// OpenSigns for JavaScript: a thin layer over the ES module that
// `make build` compiles from opensigns.bend.
import core from '../../dist/opensigns.mjs';

// The score of `text` in the signed language `signed` (default: Libras).
// Throws when the language is not in languages/registry.bend.
export function translate(text, { signed = 'bzs' } = {}) {
  const score = JSON.parse(core.translate(signed, text));
  if (score.error) throw new Error(score.error);
  return score;
}
