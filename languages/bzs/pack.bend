import Base
import ../../core/types.bend as T
import ./alphabet.bend as Alphabet
import ./lexicon.bend as Lexicon

# Libras, the Brazilian Sign Language. "bzs" is its ISO 639-3 code.

def language() -> T.Language:
  T.Language{"bzs", "Libras", Alphabet.letters(), Alphabet.folds(), Lexicon.signs()}
