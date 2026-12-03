import Base

# Uppercase for ASCII and for the accented letters of Latin-1 (U+00E0 to
# U+00FE, less the division sign U+00F7). Base's Char.to_upper is ASCII only.

def upper.pick(x: U32, shift: Bool) -> Char:
  Chr{U32.sub(x, U32.mul(Bool.to_u32(shift), 32))}

def upper.latin(+x: U32) -> Bool:
  Bool.and(Bool.and(U32.is_ge(x, 224), U32.is_le(x, 254)), Bool.not(U32.is_eq(x, 247)))

def upper.ascii(+x: U32) -> Bool:
  Bool.and(U32.is_ge(x, 97), U32.is_le(x, 122))

def upper(c: Char) -> Char:
  match c:
    case Chr{+x}:
      upper.pick(x, Bool.or(upper.ascii(x), upper.latin(x)))

def upper_all(s: String) -> String:
  match s:
    case SNil{}:
      SNil{}
    case SCon{h, t}:
      SCon{upper(h), upper_all(t)}
