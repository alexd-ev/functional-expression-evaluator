(** Core evaluation engine for expressions. *)

open Ast

val eval : env -> expr -> (float, eval_error) result
(** [eval env expr] evaluates an abstract syntax tree [expr] under a given
    variable assignment context [env]. Returns [Ok float] on success, or an
    [Error eval_error] if division by zero or unmapped variables are met. *)
