import Base
import ./core/types.bend as T
import ./core/json.bend as Json
import ./text/tokenize.bend as Text
import ./gloss/direct.bend as Gloss
import ./score/build.bend as Build
import ./languages/registry.bend as Languages

# The public entry of OpenSigns: text in, score out.

# The score of a text in a signed language.
def score(text: String, +lang: T.Language) -> T.Score:
  Build.build(Gloss.gloss(Text.tokenize(text)), lang)

def translate.with(text: String, +signed: String, found: Maybe<&2, T.Language>) -> String:
  match found:
    case Some{+lang}:
      Json.score(score(text, lang))
    case None{}:
      Json.error("unknown signed language: " ++ signed)

# The same score as JSON text, for a caller in another language. `signed`
# is the code of a signed language in languages/registry.bend.
def translate(+signed: String, text: String) -> String:
  translate.with(text, signed, Languages.find(signed))
