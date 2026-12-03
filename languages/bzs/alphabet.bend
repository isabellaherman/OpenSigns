import Base
import ../../core/types.bend as T

# The manual alphabet of Libras: the 26 letters and Ç. A shape id names an
# asset a renderer must provide; this file holds no drawing.

def letters() -> List<&2, T.Letter>:
  [
    T.Letter{'A', "bzs.alpha.a"},
    T.Letter{'B', "bzs.alpha.b"},
    T.Letter{'C', "bzs.alpha.c"},
    T.Letter{'D', "bzs.alpha.d"},
    T.Letter{'E', "bzs.alpha.e"},
    T.Letter{'F', "bzs.alpha.f"},
    T.Letter{'G', "bzs.alpha.g"},
    T.Letter{'H', "bzs.alpha.h"},
    T.Letter{'I', "bzs.alpha.i"},
    T.Letter{'J', "bzs.alpha.j"},
    T.Letter{'K', "bzs.alpha.k"},
    T.Letter{'L', "bzs.alpha.l"},
    T.Letter{'M', "bzs.alpha.m"},
    T.Letter{'N', "bzs.alpha.n"},
    T.Letter{'O', "bzs.alpha.o"},
    T.Letter{'P', "bzs.alpha.p"},
    T.Letter{'Q', "bzs.alpha.q"},
    T.Letter{'R', "bzs.alpha.r"},
    T.Letter{'S', "bzs.alpha.s"},
    T.Letter{'T', "bzs.alpha.t"},
    T.Letter{'U', "bzs.alpha.u"},
    T.Letter{'V', "bzs.alpha.v"},
    T.Letter{'W', "bzs.alpha.w"},
    T.Letter{'X', "bzs.alpha.x"},
    T.Letter{'Y', "bzs.alpha.y"},
    T.Letter{'Z', "bzs.alpha.z"},
    T.Letter{'Ç', "bzs.alpha.c-cedilla"}
  ]

# The accented vowels of Portuguese, spelled as their base letter.
# UNVERIFIED with a Libras signer: whether fingerspelling marks an accent.
def folds() -> List<&2, T.Fold>:
  [
    T.Fold{'Á', 'A'},
    T.Fold{'À', 'A'},
    T.Fold{'Â', 'A'},
    T.Fold{'Ã', 'A'},
    T.Fold{'É', 'E'},
    T.Fold{'Ê', 'E'},
    T.Fold{'Í', 'I'},
    T.Fold{'Ó', 'O'},
    T.Fold{'Ô', 'O'},
    T.Fold{'Õ', 'O'},
    T.Fold{'Ú', 'U'},
    T.Fold{'Ü', 'U'}
  ]
