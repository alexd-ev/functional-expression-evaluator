open Ast

let rec eval (env : env) (expr : expr) : (float, eval_error) result =
  match expr with
  | Lit n -> Ok n
  | Var x -> (
      match List.assoc_opt x env with
      | Some v -> Ok v
      | None -> Error (UnboundVariable x))
  | BinOp (op, left, right) -> (
      match eval env left with
      | Error err -> Error err
      | Ok l_val -> (
          match eval env right with
          | Error err -> Error err
          | Ok r_val -> (
              match op with
              | Add -> Ok (l_val +. r_val)
              | Sub -> Ok (l_val -. r_val)
              | Mul -> Ok (l_val *. r_val)
              | Div ->
                  if r_val = 0.0 then Error DivisionByZero
                  else Ok (l_val /. r_val))))
