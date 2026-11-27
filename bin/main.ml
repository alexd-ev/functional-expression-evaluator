open Functional_expression_evaluator
open Ast
open Pipeline

let () =
  let sample_env = [ ("x", 42.0); ("y", 2.0) ] in
  let expressions =
    [
      BinOp (Add, Lit 10.0, Var "x");
      BinOp (Div, Lit 100.0, Var "y");
      BinOp (Div, Lit 5.0, Lit 0.0) (* Skips division by zero *);
    ]
  in
  let results = process_batch sample_env expressions in
  let total = compute_sum_of_valid results in
  Printf.printf "Functional pipeline execution complete. Valid sum: %f\n" total
