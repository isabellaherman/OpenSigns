import Base
import ../core/types.bend as T
import ./bzs/pack.bend as Bzs

# Every signed language the toolkit ships, by code. A new language is a new
# folder beside bzs/ and a new line here.

def find.pick(hit: Bool, lang: T.Language, rest: Maybe<&2, T.Language>) -> Maybe<&2, T.Language>:
  match hit:
    case True{}:
      Some{lang}
    case False{}:
      rest

def find(+code: String) -> Maybe<&2, T.Language>:
  find.pick(String.eq(code, "bzs"), Bzs.language(), None{})
