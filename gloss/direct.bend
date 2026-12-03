import Base
import ../core/types.bend as T
import ../text/case.bend as Case

# The simplest glosser: one gloss per word, in the order written, keyed by
# the word in uppercase. It does no lemmatization and no reordering, so its
# output follows the grammar of the spoken language, not of the signed one.
# Glossers that apply a language pair's rules sit beside this file.

def one(tok: T.Token) -> T.Gloss:
  match tok:
    case T.Word{+w}:
      T.Lemma{w, Case.upper_all(w)}
    case T.Mark{c}:
      T.Stop{c}

def gloss(toks: List<&2, T.Token>) -> List<&2, T.Gloss>:
  match toks:
    case Nil{}:
      Nil{}
    case Con{h, t}:
      Con{one(h), gloss(t)}
