(** Abstract Syntax Tree and environment definitions for the evaluator. *)

type op =
  | Add
  | Sub
  | Mul
  | Div  (** Binary operations supported by the evaluator. *)

type expr =
  | Lit of float
  | BinOp of op * expr * expr
  | Var of string
      (** The core AST representation for mathematical expressions. *)

type eval_error =
  | DivisionByZero
  | UnboundVariable of string
      (** Error states encountered during calculation. *)

type env = (string * float) list
(** An environment mapping variable names to their current floating-point
    values. *)
