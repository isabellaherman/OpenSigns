import Base
import ../core/types.bend as T

# Gloss to sign id, by a linear search. A lexicon of thousands of entries
# will want a Map built once; the signature stays the same.

def find.pick(hit: Bool, sign: String, rest: Maybe<&2, String>) -> Maybe<&2, String>:
  match hit:
    case True{}:
      Some{sign}
    case False{}:
      rest

def find(+key: String, signs: List<&2, T.Entry>) -> Maybe<&2, String>:
  match signs:
    case Nil{}:
      None{}
    case Con{T.Entry{gloss, sign}, t}:
      find.pick(String.eq(key, gloss), sign, find(key, t))
