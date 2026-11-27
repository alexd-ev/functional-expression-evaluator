open Alcotest
open Functional_expression_evaluator
open Ast
open Eval

(* Define a custom testable type printer so Alcotest can display errors cleanly *)
let eval_result_testable =
  let pp ppf = function
    | Ok v -> Format.fprintf ppf "Ok(%f)" v
    | Error DivisionByZero -> Format.fprintf ppf "Error(DivisionByZero)"
    | Error (UnboundVariable x) ->
        Format.fprintf ppf "Error(UnboundVariable %s)" x
  in
  testable pp ( = )

let test_pure_literal () =
  let env = [] in
  check eval_result_testable "Literals return their exact value" (Ok 42.0)
    (eval env (Lit 42.0))

let test_variable_lookup () =
  let env = [ ("x", 10.0); ("y", 5.0) ] in
  check eval_result_testable "Resolves x bound in context" (Ok 10.0)
    (eval env (Var "x"));
  check eval_result_testable "Fails cleanly on missing variable"
    (Error (UnboundVariable "z")) (eval env (Var "z"))

let test_division_by_zero () =
  let env = [] in
  let expr = BinOp (Div, Lit 10.0, Lit 0.0) in
  check eval_result_testable "Catches div by zero boundary safely"
    (Error DivisionByZero) (eval env expr)

(* Register tests into named suites *)
let () =
  run "Functional Evaluator Suite"
    [
      ( "Pure Mechanics",
        [
          test_case "Evaluate Literals" `Quick test_pure_literal;
          test_case "Variable Mapping" `Quick test_variable_lookup;
          test_case "Safety Constraints" `Quick test_division_by_zero;
        ] );
    ]
