(** Changes one thing in a wave: an edge, a pause, a level. Times in ns from the start of the wave. *)

open! Base

type t =
  { first : int (** the pins at the start *)
  ; edges : (int * int) list (** time, pin; in order *)
  ; length : int
  }

let of_wave (w : Dkit.wave) =
  let w = List.filter w ~f:(fun (_, ns) -> ns > 0) in
  let first = fst (List.hd_exn w) in
  let (_, length), edges =
    List.fold_map w ~init:(first, 0) ~f:(fun (was, t) (p, ns) -> (p, t + ns), List.filter_map (List.range 0 8) ~f:(fun k -> Option.some_if (Dkit.has (was lxor p) k) (t, k)))
  in
  { first; edges = List.concat edges; length }
;;

let to_wave e : Dkit.wave =
  let edges = List.stable_sort e.edges ~compare:(fun (a, _) (b, _) -> Int.compare a b) in
  let rec go pins now = function
    | [] -> [ pins, e.length - now ]
    | (t, k) :: rest -> (pins, t - now) :: go (pins lxor Dkit.bit k) t rest
  in
  go e.first 0 edges |> List.filter ~f:(fun (_, ns) -> ns > 0)
;;

(** The times at which the pin rises, or falls. *)
let times ~rises e pin =
  List.filter_map e.edges ~f:(fun (t, k) -> Option.some_if (k = pin) t) |> List.filteri ~f:(fun n _ -> Bool.equal (Bool.( <> ) (Dkit.has e.first pin) (n % 2 = 0)) rises)
;;

let rises = times ~rises:true
let falls = times ~rises:false

(** The pin's edge at [at] comes [by] later, and nothing else changes. *)
let move e pin ~at ~by =
  if not (List.mem e.edges (at, pin) ~equal:[%equal: int * int]) then raise_s [%message "no such edge" (pin : int) (at : int)];
  { e with edges = List.map e.edges ~f:(fun (t, k) -> (if t = at && k = pin then t + by else t), k) }
;;

(** Everything from [at] on comes [by] later (earlier if it is negative: nothing may lie in the time that is cut). *)
let delay e ~at ~by =
  List.iter e.edges ~f:(fun (t, _) -> if t >= at + Int.min 0 by && t < at then raise_s [%message "an edge in the time that is cut" (t : int)]);
  { e with edges = List.map e.edges ~f:(fun (t, k) -> (if t >= at then t + by else t), k); length = e.length + by }
;;

(** The pin has the other level from [at] to [till]. *)
let invert e pin ~at ~till =
  let toggle edges x = if List.mem edges x ~equal:[%equal: int * int] then List.filter edges ~f:(fun y -> not ([%equal: int * int] x y)) else x :: edges in
  { e with edges = toggle (toggle e.edges (at, pin)) (till, pin) }
;;

(** The wave up to [at]. *)
let cut e ~at = { e with edges = List.filter e.edges ~f:(fun (t, _) -> t < at); length = at }
