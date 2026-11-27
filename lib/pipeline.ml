open Ast
open Eval

let process_batch (env : env) (exprs : expr list) :
    (float, eval_error) result list =
  let rec loop acc = function
    | [] -> List.rev acc
    | e :: es -> loop (eval env e :: acc) es
  in
  loop [] exprs

let compute_sum_of_valid (results : (float, eval_error) result list) : float =
  List.fold_left
    (fun acc res -> match res with Ok value -> acc +. value | Error _ -> acc)
    0.0 results
