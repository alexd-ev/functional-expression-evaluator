(lang dune 3.25)

(name functional-expression-evaluator)

(generate_opam_files true)

(source
 (github alexd-ev/functional-expression-evaluator))

(authors "Alex Davidson <alexdev719@gmail.com>")

(maintainers "Alex Davidson <alexdev719@gmail.com>")

(license GPL-3.0-only)

(documentation
 https://github.com/alexd-ev/functional-expression-evaluator/blob/main/README.md)

(package
 (name functional-expression-evaluator)
 (synopsis "A mathematical expression evaluator written in OCaml")
 (description
  "An expression evaluator that can parse and evaluate valid mathematical expressions.")
 (depends
  ocaml
  (alcotest :with-test))
 (tags
  ("OCaml"
   "mathematics"
   "expression-evaluation"
   "parser"
   "evaluator"
   "functional-programming")))

; See the complete stanza docs at https://dune.readthedocs.io/en/stable/reference/dune-project/index.html
