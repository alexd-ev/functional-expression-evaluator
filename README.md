# Functional Expression Evaluator
## Overview
My mathematical functional expression evaluator project in OCaml. Utilises the Dune build system and Meta Language Interfaces for the libraries.

## Technical Specification
To run the project locally, the [opam](https://opam.ocaml.org/) package manager for OCaml is required. Create a local opam switch, which is similar to a virtual environment with a stable version by running this command in a terminal:
```bash
opam switch create . 5.3.0
```

## Project Structure
```
functional-expression-evaluator/
├── _build                                      - Generated build directory
├── _opam                                       - Generated local opam switch environment
├── bin/
│   ├── dune                                    - Executable configuration
│   └── main.ml                                 - Main console entrypoint
├── lib/
│   ├── dune                                    - Library configuration
│   ├── *.ml                                    - Library implementations
│   └── *.mli                                   - Library interfaces
├── test/
│   ├── dune                                    - Testing configuration
│   └── test_functional_expression_evaluator.ml - Unit tests
├── .gitignore                                  - Ignore ocamlbuild and switch files
├── .ocamlformat                                - OCaml formatter
├── dune-project                                - Dune project metadata configuration
├── functional-expression-evaluator.opam        - Build configuration
├── LICENSE                                     - GPL-3.0 licence
└── README.md                                   - Documentation
```

## Libraries
* `dune` (Build system)
* `ocaml` (Toplevel interpreter)
* `alcotest` (Testing framework)
* `odoc` (Build documentation)
* `functional-expression-evaluator`
    * `ast.mli` (Abstract syntax tree type definitions)
    * `eval.mli` (Expression evaluation engine)
    * `pipeline.mli` (Expression batch processor)

# Author
`alexd-ev` (Alex Davidson)

Copyright Alex Davidson (c) 2026
