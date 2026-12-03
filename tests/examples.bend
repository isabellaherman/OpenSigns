import Base
import ../core/types.bend as T
import ../core/json.bend as Json
import ../opensigns.bend as OpenSigns

# Examples the checker runs: each def is a proof that a call computes to
# the text beside it. `bend tests/examples.bend --check-only` is the test.

# A word with no sign is spelled; an accent folds to its base letter.
def spells_a_word() -> {OpenSigns.translate("bzs", "Água") == "{\"version\":1,\"signed\":\"bzs\",\"items\":[{\"kind\":\"spell\",\"source\":\"Água\",\"letters\":[{\"char\":\"A\",\"shape\":\"bzs.alpha.a\"},{\"char\":\"G\",\"shape\":\"bzs.alpha.g\"},{\"char\":\"U\",\"shape\":\"bzs.alpha.u\"},{\"char\":\"A\",\"shape\":\"bzs.alpha.a\"}]}]}" : String}:
  {==}

# Punctuation becomes a pause; spaces only separate.
def keeps_punctuation() -> {OpenSigns.translate("bzs", "  oi ?") == "{\"version\":1,\"signed\":\"bzs\",\"items\":[{\"kind\":\"spell\",\"source\":\"oi\",\"letters\":[{\"char\":\"O\",\"shape\":\"bzs.alpha.o\"},{\"char\":\"I\",\"shape\":\"bzs.alpha.i\"}]},{\"kind\":\"pause\",\"mark\":\"?\"}]}" : String}:
  {==}

# A character outside the manual alphabet stays in the score, with no shape.
def keeps_unknown_characters() -> {OpenSigns.translate("bzs", "a7") == "{\"version\":1,\"signed\":\"bzs\",\"items\":[{\"kind\":\"spell\",\"source\":\"a7\",\"letters\":[{\"char\":\"A\",\"shape\":\"bzs.alpha.a\"},{\"char\":\"7\",\"shape\":null}]}]}" : String}:
  {==}

# Ç has a shape of its own, in either case.
def spells_cedilla() -> {OpenSigns.translate("bzs", "ç") == "{\"version\":1,\"signed\":\"bzs\",\"items\":[{\"kind\":\"spell\",\"source\":\"ç\",\"letters\":[{\"char\":\"Ç\",\"shape\":\"bzs.alpha.c-cedilla\"}]}]}" : String}:
  {==}

# An unknown language is an error, not an empty score.
def refuses_unknown_language() -> {OpenSigns.translate("xx", "oi") == "{\"version\":1,\"error\":\"unknown signed language: xx\"}" : String}:
  {==}

# Quotes and backslashes are escaped.
def escapes_json() -> {Json.text("a\"b\\c") == "\"a\\\"b\\\\c\"" : String}:
  {==}

# A lexicon entry wins over spelling, and is found whatever the case typed.
def toy() -> T.Language:
  T.Language{"toy", "Toy", [T.Letter{'O', "toy.o"}, T.Letter{'I', "toy.i"}], [], [T.Entry{"ÁGUA", "toy.sign.agua"}]}

def prefers_a_sign() -> {Json.score(OpenSigns.score("água oi", toy())) == "{\"version\":1,\"signed\":\"toy\",\"items\":[{\"kind\":\"sign\",\"gloss\":\"ÁGUA\",\"sign\":\"toy.sign.agua\"},{\"kind\":\"spell\",\"source\":\"oi\",\"letters\":[{\"char\":\"O\",\"shape\":\"toy.o\"},{\"char\":\"I\",\"shape\":\"toy.i\"}]}]}" : String}:
  {==}
