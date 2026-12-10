let word () = 
  let word = Parseff.identifier Char.Ascii.is_alphanum Char.Ascii.is_alphanum in
  let _ = Parseff.skip_whitespace () in 
  word


let integer () =
  let _ = Parseff.skip_whitespace () in
  let _ = Parseff.optional (fun _ -> Parseff.char '+') in 
  Parseff.integer ()

let position () = 
  let x = integer () in 
  let _ = Parseff.char ',' in 
  let y = integer () in 
  let _ = Parseff.skip_whitespace () in
  (x, y)


let position_at () =
  let name = word () in
  let _ = Parseff.literal "is at " in
  let pos = position () in 
  [(name, [], fun _ -> pos)]

let (++) (x1, y1) (x2, y2) = (x1 + x2, y1 + y2)
let (--) (x1, y1) (x2, y2) = (x1 - x2, y1 - y2)

let position_from () =
  let name = word () in 
  let _ = Parseff.literal "is " in
  let pos = position () in 
  let _ = Parseff.literal "from " in
  let source = word () in 
  [(name, [source], fun f ->  (f source) ++ pos); source, [name], fun f -> (f name) -- pos]

let mid (x1, y1) (x2, y2) = ((x1 + x2) / 2, (y1 + y2) / 2)

let position_between () = 
  let name = word () in 
  let _ = Parseff.literal "is between " in 
  let source1 = word () in 
  let _ = Parseff.literal "and " in 
  let source2 = word () in 
  [
    (name, [source1; source2], fun f -> mid (f source1) (f source2));
    (source1, [source2; name], fun f -> let np = f name in let ns = f source2 in np ++ (np -- ns));
    (source2, [source1; name], fun f -> let np = f name in let ns = f source1 in np ++ (np -- ns))
  ]

let position_instr () = 
  Parseff.one_of [position_at; position_from; position_between] 

let compute_table = Hashtbl.create 1000

let instrs =
  In_channel.input_lines stdin
  |> List.map (fun s -> Parseff.parse s position_instr |> Result.get_ok)
  |> List.flatten
  |> List.map (fun (name, deps, fallback) -> Hashtbl.add compute_table (name, deps) fallback)

let value_table = Hashtbl.create 1000

let rec lookup name = 
  match Hashtbl.find_opt value_table name with
  | Option.None -> 
    let compute = Hashtbl.find compute_table name in 
    let _ = Hashtbl.remove compute_table name in
    let value = compute lookup in 
    let _ = Hashtbl.add value_table name value in 
    value
  | Option.Some v -> v

let () = 
    let (x, y) = lookup "SHOVEL" in 
    let _ = print_int x in 
    let _ = print_string "," in 
    let _ = print_int y in 
    let _ = print_newline () in 
    let (x, y) = lookup "X" in 
    let _ = print_int x in 
    let _ = print_string "," in 
    let _ = print_int y in 
    ()
    




