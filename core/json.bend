import Base
import ./types.bend as T

# A score as JSON text: the form in which it leaves Bend for a renderer or
# for a program in another language. The "version" field names this layout.

def hex(+n: U32) -> Char:
  Chr{U32.add(n, U32.add(48, U32.mul(Bool.to_u32(U32.is_gt(n, 9)), 39)))}

def escape.control(+x: U32) -> String:
  "\\u00" ++ SCon{hex(U32.div(x, 16)), SCon{hex(U32.mod(x, 16)), SNil{}}}

def escape.pick(+x: U32, quote: Bool, slash: Bool, control: Bool) -> String:
  match quote slash control:
    case True{} _ _:
      "\\\""
    case False{} True{} _:
      "\\\\"
    case False{} False{} True{}:
      escape.control(x)
    case False{} False{} False{}:
      SCon{Chr{x}, SNil{}}

def escape.char(c: Char) -> String:
  match c:
    case Chr{+x}:
      escape.pick(x, U32.is_eq(x, 34), U32.is_eq(x, 92), U32.is_lt(x, 32))

def escape(s: String) -> String:
  match s:
    case SNil{}:
      SNil{}
    case SCon{h, t}:
      String.append(escape.char(h), escape(t))

def text(s: String) -> String:
  "\"" ++ escape(s) ++ "\""

def char(c: Char) -> String:
  text(SCon{c, SNil{}})

def glyph(g: T.Glyph) -> String:
  match g:
    case T.Known{c, sh}:
      "{\"char\":" ++ char(c) ++ ",\"shape\":" ++ text(sh) ++ "}"
    case T.Unknown{c}:
      "{\"char\":" ++ char(c) ++ ",\"shape\":null}"

def glyphs(gs: List<&2, T.Glyph>) -> List<&2, String>:
  match gs:
    case Nil{}:
      Nil{}
    case Con{h, t}:
      Con{glyph(h), glyphs(t)}

def item(i: T.Item) -> String:
  match i:
    case T.Sign{gloss, sign}:
      "{\"kind\":\"sign\",\"gloss\":" ++ text(gloss) ++ ",\"sign\":" ++ text(sign) ++ "}"
    case T.Spell{source, letters}:
      "{\"kind\":\"spell\",\"source\":" ++ text(source) ++ ",\"letters\":[" ++ String.join(glyphs(letters), ",") ++ "]}"
    case T.Pause{c}:
      "{\"kind\":\"pause\",\"mark\":" ++ char(c) ++ "}"

def items(xs: List<&2, T.Item>) -> List<&2, String>:
  match xs:
    case Nil{}:
      Nil{}
    case Con{h, t}:
      Con{item(h), items(t)}

def score(s: T.Score) -> String:
  match s:
    case T.Score{signed, its}:
      "{\"version\":1,\"signed\":" ++ text(signed) ++ ",\"items\":[" ++ String.join(items(its), ",") ++ "]}"

def error(message: String) -> String:
  "{\"version\":1,\"error\":" ++ text(message) ++ "}"
