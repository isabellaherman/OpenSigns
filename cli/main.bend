import Base
import ../opensigns.bend as OpenSigns

# opensigns <signed language> <text>: prints the score of the text as JSON.

def run(args: List<String>) -> IO(Unit):
  match args:
    case Con{program, Con{signed, Con{text, Nil{}}}}:
      IO.print(OpenSigns.translate(signed, text))
    case other:
      do IO<Unit>:
        IO.print_err("usage: opensigns <signed language> <text>")
        IO.exit(2)

def main() -> IO(Unit):
  do IO<Unit>:
    args : List<String> <- IO.args()
    run(args)
