import Base
import ../core/types.bend as T
import ../text/case.bend as Case

# Fingerspelling: the fallback for a word the lexicon has no sign for.

def fold.pick(hit: Bool, to: Char, rest: Char) -> Char:
  match hit:
    case True{}:
      to
    case False{}:
      rest

def fold(+c: Char, folds: List<&2, T.Fold>) -> Char:
  match folds:
    case Nil{}:
      c
    case Con{T.Fold{a, b}, t}:
      fold.pick(Char.is_eq(c, a), b, fold(c, t))

def shape.pick(hit: Bool, shape: String, rest: Maybe<&2, String>) -> Maybe<&2, String>:
  match hit:
    case True{}:
      Some{shape}
    case False{}:
      rest

def shape(+c: Char, letters: List<&2, T.Letter>) -> Maybe<&2, String>:
  match letters:
    case Nil{}:
      None{}
    case Con{T.Letter{ch, sh}, t}:
      shape.pick(Char.is_eq(c, ch), sh, shape(c, t))

def glyph.make(orig: Char, base: Char, found: Maybe<&2, String>) -> T.Glyph:
  match found:
    case Some{sh}:
      T.Known{base, sh}
    case None{}:
      T.Unknown{orig}

def glyph.at(orig: Char, +base: Char, letters: List<&2, T.Letter>) -> T.Glyph:
  glyph.make(orig, base, shape(base, letters))

def glyph(+c: Char, letters: List<&2, T.Letter>, folds: List<&2, T.Fold>) -> T.Glyph:
  glyph.at(c, fold(Case.upper(c), folds), letters)

def word(w: String, +letters: List<&2, T.Letter>, +folds: List<&2, T.Fold>) -> List<&2, T.Glyph>:
  match w:
    case SNil{}:
      Nil{}
    case SCon{+h, t}:
      Con{glyph(h, letters, folds), word(t, letters, folds)}
