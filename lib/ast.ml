type op = Add | Sub | Mul | Div
type expr = Lit of float | BinOp of op * expr * expr | Var of string
type eval_error = DivisionByZero | UnboundVariable of string
type env = (string * float) list
