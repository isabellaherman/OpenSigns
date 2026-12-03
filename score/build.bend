import Base
import ../core/types.bend as T
import ../lexicon/lookup.bend as Lookup
import ../lexicon/spell.bend as Spell

# Glosses to a score: a sign where the lexicon has one, a spelled word
# where it does not, a pause at each punctuation mark.

def item.make(+source: String, key: String, found: Maybe<&2, String>, +lang: T.Language) -> T.Item:
  match found:
    case Some{sign}:
      T.Sign{key, sign}
    case None{}:
      T.Language{code, name, letters, folds, signs} = lang
      T.Spell{source, Spell.word(source, letters, folds)}

def item(g: T.Gloss, +lang: T.Language) -> T.Item:
  match g:
    case T.Lemma{source, +key}:
      T.Language{code, name, letters, folds, signs} = lang
      item.make(source, key, Lookup.find(key, signs), lang)
    case T.Stop{c}:
      T.Pause{c}

def items(gs: List<&2, T.Gloss>, +lang: T.Language) -> List<&2, T.Item>:
  match gs:
    case Nil{}:
      Nil{}
    case Con{h, t}:
      Con{item(h, lang), items(t, lang)}

def build(gs: List<&2, T.Gloss>, +lang: T.Language) -> T.Score:
  T.Language{code, name, letters, folds, signs} = lang
  T.Score{code, items(gs, lang)}
