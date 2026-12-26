(* Devices with a planted breaking point for host/spex_margin.py (plan v3, T3.4), written from the bus rules, not from the probe specs. They
   see only the pads. A device measures the time that matters to it, in clocks, and [ok] says whether it still works at that time. *)
open! Base
module H = Harness

(** [x], [y]: clocks. The time under test gets shorter in a sweep. *)
let verdict ~model ~x ~y ~seed =
  let rng = Random.State.make [| seed |] and stuck = ref false in
  match model with
  | "exact" -> fun m -> m >= x
  | "random" -> fun m -> m >= x - y + Random.State.int rng ((2 * y) + 1)
  | "never" -> fun _ -> true
  | "always" -> fun _ -> false
  | "stuck" -> fun m -> if m < x then stuck := true; not !stuck
  | "band" -> fun m -> not (m >= x && m <= y)
  | m -> failwith ("no margin device " ^ m)
;;

(* UART device: the shortest of the frame's levels is its bit time; the bytes sent have edges at every bit (0x55). It answers with a low
   pulse on [rx] 100 clocks after the stop bit began. *)
let uart ~tx ~rx ok =
  let last = ref 1 and since = ref 0 and edges = ref 0 and least = ref Int.max_value and answer = ref (-1) in
  fun ~out ~oe ->
    let pads = H.pullups ~out ~oe in
    let l = (pads lsr tx) land 1 in
    Int.incr since;
    if l <> !last
    then (
      if !edges > 0 then least := min !least !since;
      Int.incr edges; since := 0; last := l;
      if !edges = 10 then (if ok !least then answer := 0; edges := 0; least := Int.max_value))
    else if !since > 20_000 then (edges := 0; least := Int.max_value);
    if !answer >= 0 then Int.incr answer;
    let low = !answer > 100 && !answer < 400 in
    if !answer >= 400 then answer := -1;
    if low then pads land lnot (1 lsl rx) else pads
;;

(* I2C target with any address: START, eight rises of SCL, then the ACK while SCL is low, until its next fall. It measures the shortest SCL low
   time before the eight bits. *)
let i2c ~scl ~sda ok =
  let c0 = ref 1 and d0 = ref 1 and since = ref 0 and rises = ref (-1) and least = ref Int.max_value and ack = ref false in
  fun ~out ~oe ->
    let pads = H.pullups ~out ~oe in
    let pads = if !ack then pads land lnot (1 lsl sda) else pads in
    let c = (pads lsr scl) land 1 and d = (pads lsr sda) land 1 in
    Int.incr since;
    if c = 1 && !c0 = 1 && d <> !d0 then (rises := (if d = 0 then 0 else -1); least := Int.max_value);
    if c <> !c0
    then (
      if !rises >= 0
      then
        if c = 1 then (Int.incr rises; if !rises <= 8 then least := min !least !since)
        else if !rises = 8 then ack := ok !least
        else if !rises = 9 then (ack := false; rises := -1);
      since := 0);
    c0 := c; d0 := d;
    pads
;;

(* 1-Wire device: after a low of the master that is long enough for it, a presence pulse 30 us after the rise, 120 us long. Lows under 100 us are
   no reset for any device and are not asked about. *)
let onewire ~pin ~u ok =
  let l0 = ref 1 and since = ref 0 and answer = ref (-1) in
  fun ~out ~oe ->
    let pads = H.pullups ~out ~oe in
    let l = (pads lsr pin) land 1 in
    Int.incr since;
    if l <> !l0 then (if l = 1 && !since > 100 * u && ok !since then answer := 0; since := 0; l0 := l);
    if !answer >= 0 then Int.incr answer;
    let low = !answer > 30 * u && !answer < 150 * u in
    if !answer >= 150 * u then answer := -1;
    if low then pads land lnot (1 lsl pin) else pads
;;

let device bus ok =
  match bus with
  | "uart" -> uart ~tx:0 ~rx:1 ok
  | "i2c" -> i2c ~scl:0 ~sda:1 ok
  | "onewire" -> onewire ~pin:0 ~u:40 ok
  | b -> failwith ("no margin bus " ^ b)
;;
