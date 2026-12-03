import Base
import ../core/types.bend as T

# Text to tokens: words split on spaces, each punctuation mark on its own.

type Class is Data:
  Space{}
  Punct{}
  Other{}

def is_mark.go(+c: Char, marks: String) -> Bool:
  match marks:
    case SNil{}:
      False{}
    case SCon{h, t}:
      Bool.or(Char.is_eq(c, h), is_mark.go(c, t))

def is_mark(+c: Char) -> Bool:
  is_mark.go(c, ".,;:!?")

def classify.pick(space: Bool, mark: Bool) -> Class:
  match space mark:
    case True{} _:
      Space{}
    case False{} True{}:
      Punct{}
    case False{} False{}:
      Other{}

def classify(+c: Char) -> Class:
  classify.pick(Char.is_space(c), is_mark(c))

# Adds a letter to the word being built, which is always the head.
def push.letter(c: Char, toks: List<&2, T.Token>) -> List<&2, T.Token>:
  match toks:
    case Con{T.Word{w}, rest}:
      Con{T.Word{SCon{c, w}}, rest}
    case other:
      Con{T.Word{SCon{c, SNil{}}}, other}

def push(c: Char, k: Class, toks: List<&2, T.Token>) -> List<&2, T.Token>:
  match k:
    case Space{}:
      Con{T.Word{SNil{}}, toks}
    case Punct{}:
      Con{T.Word{SNil{}}, Con{T.Mark{c}, toks}}
    case Other{}:
      push.letter(c, toks)

def scan(s: String) -> List<&2, T.Token>:
  match s:
    case SNil{}:
      Con{T.Word{SNil{}}, Nil{}}
    case SCon{+h, t}:
      push(h, classify(h), scan(t))

def keep(tok: T.Token) -> Bool:
  match tok:
    case T.Word{w}:
      Bool.not(String.is_empty(w))
    case T.Mark{c}:
      True{}

def tokenize(s: String) -> List<&2, T.Token>:
  List.filter(~T.Token, ~keep, scan(s))
