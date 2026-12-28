(** The arithmetic of a compute record's operation (ENGINE.md, F2.2): combinational, one copy in [Engine]. In a module of its own so that a test can
    try every pair of inputs. *)

open! Base
open! Hardcaml
open Layout

module I = struct
  type 'a t =
    { code : 'a [@bits 3]
    ; with_carry : 'a
    ; set_flags : 'a
    ; a : 'a [@bits 8]
    ; b : 'a [@bits 8]
    ; z : 'a (** the flags before *)
    ; c : 'a
    ; n : 'a
    }
  [@@deriving hardcaml]
end

module O = struct
  type 'a t =
    { result : 'a [@bits 8]
    ; z_next : 'a
    ; c_next : 'a
    ; n_next : 'a
    }
  [@@deriving hardcaml]
end

let create (i : Signal.t I.t) : Signal.t O.t =
  let open Signal in
  let is_op k = i.code ==:. k in
  let shr = is_op Compute.Op.shr in
  let minus = is_op Compute.Op.sub |: is_op Compute.Op.cmp in
  (* A - B - borrow = A + ~B + ~borrow *)
  let carry_in = mux2 (is_op Compute.Op.adc |: (is_op Compute.Op.sub &: i.with_carry)) (i.c ^: minus) minus in
  let sum = uresize i.a 9 +: uresize (i.b ^: repeat minus 8) 9 +: uresize carry_in 9 in
  let result =
    let s = select sum 7 0 in
    mux i.code [ s; s; s; s; i.a &: i.b; i.a ^: i.b; i.b; concat_msb [ i.with_carry &: i.c; select i.a 7 1 ] ]
  in
  { result
  ; z_next = mux2 i.set_flags (result ==:. 0) i.z
  ; n_next = mux2 i.set_flags result.:(7) i.n
  ; c_next = mux2 (i.set_flags &: (~:(i.code.:(2)) |: shr)) (mux2 shr i.a.:(0) (sum.:(8) ^: minus)) i.c
  }
;;
