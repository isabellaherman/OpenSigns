import Base

# The contracts every stage speaks. A stage reads one of these and writes
# the next; no stage knows which language it is working on.

# What the tokenizer cuts a text into.
type Token is Data:
  Word{text: String}
  Mark{char: Char}

# What the gloss stage hands to the score stage: a word under the key the
# lexicon is searched by, or a punctuation mark.
type Gloss is Data:
  Lemma{source: String, key: String}
  Stop{mark: Char}

# One fingerspelled character. Unknown keeps a character the manual
# alphabet has no shape for, so nothing typed is ever dropped in silence.
type Glyph is Data:
  Known{char: Char, shape: String}
  Unknown{char: Char}

# One step of a score.
#   Sign:  a lexical sign, named by its gloss and by the id of its asset
#   Spell: a word with no sign, spelled one handshape per character
#   Pause: a punctuation mark, kept for the renderer and for grammar rules
type Item is Data:
  Sign{gloss: String, sign: String}
  Spell{source: String, letters: List<&2, Glyph>}
  Pause{mark: Char}

# The neutral output of the pipeline: what to sign, in order, in which
# signed language. Renderers read only this.
type Score is Data:
  Score{signed: String, items: List<&2, Item>}

# A signed language as data.
#   letters: the manual alphabet, one shape id per character
#   folds:   characters spelled as another one (a lowercase or accented
#            letter as its base letter)
#   signs:   the lexicon, gloss to sign id
type Letter is Data:
  Letter{char: Char, shape: String}

type Fold is Data:
  Fold{from: Char, to: Char}

type Entry is Data:
  Entry{gloss: String, sign: String}

type Language is Data:
  Language{
    code: String,
    name: String,
    letters: List<&2, Letter>,
    folds: List<&2, Fold>,
    signs: List<&2, Entry>
  }
