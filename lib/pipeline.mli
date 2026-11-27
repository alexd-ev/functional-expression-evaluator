(** High-performance, stack-safe data pipelines for processing expression
    batches. *)

open Ast

val process_batch : env -> expr list -> (float, eval_error) result list
(** [process_batch env exprs] maps an entire list of expressions to their
    evaluation results in a stack-safe, tail-recursive loop. *)

val compute_sum_of_valid : (float, eval_error) result list -> float
(** [compute_sum_of_valid results] is a higher-order fold that filters out
    failures and accumulates the sum of all successfully evaluated expressions.
*)
