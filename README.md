# Functional Expression Evaluator
## Overview
My mathematical functional expression evaluator project in OCaml. Utilises the Dune build system and Meta Language Interfaces for the libraries. The project showcases functional programming.

## Technical Specification
To run the project locally, the [opam](https://opam.ocaml.org/) package manager for OCaml is required. Run this command in a terminal to initialise `opam` and setup a base switch if have not already:
```bash
opam init
```
Follow the prompts if any, then create a local opam switch (similar to a virtual environment) with the project and testing dependencies, with a stable version and also generate the executable:
```bash
opam switch create . 5.3.0 --with-test -y
```
Now activate the opam switch environment:
#### macOS/Linux/WSL
```bash
eval $(opam env)
```

#### Windows
```bash
(& opam env) -split '\r?\n' | ForEach-Object { Invoke-Expression $_ }
```

Then can run the executable directly:
```bash
functional-expression-evaluator
```
Or can build the project and run the byte-compiled executable:
```bash
dune exec bin/main.exe
```
Testing suite:
```bash
dune test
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

## Source Files
```
main.ml                                         - Main application entrypoint
ast.ml                                          - Abstract syntax tree type definitions
eval.ml                                         - Expression evaluation engine implementation
pipeline.ml                                     - Expression batch processor implementation
```

## Project Structure
```
functional-expression-evaluator/
├── _build/                                     - Generated build directory
├── _opam/                                      - Generated local opam switch environment
├── .vscode/
│   └── settings.json                           - IDE settings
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
├── LICENSE                                     - GPL-3.0 licence
├── README.md                                   - Documentation
├── dune-project                                - Dune project metadata configuration
└── functional-expression-evaluator.opam        - Build configuration
```

# Author
`alexd-ev` (Alex Davidson)

Copyright Alex Davidson (c) 2026
