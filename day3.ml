let uncurry f (x, y) = f x y

let rec unhaskell vals = match vals with 
  | [] -> 0
  | h :: [] -> 0
  | x :: y :: t  -> 
    let a = unhaskell (y :: t) in
    if x = y then a + 1 else a

let debug f n = 
  let () = print_int @@ f n in
  let () = print_newline () in
  n



let a = In_channel.input_lines stdin
  |> List.map @@ Fun.compose List.of_seq String.to_seq
  |> List.mapi (fun i -> List.mapi (fun j c -> (i, j, c)))
  |> List.flatten
  |> List.filter (fun (i, j, c) -> (c = '#'))
  |> List.map (fun (i, j, c) -> (i, j))
  |> debug List.length
  |> List.to_seq
  |> fun x -> Seq.product x x
  |> List.of_seq
  |> debug List.length
  |> List.filter (fun ((i, j), (x, y)) -> abs (x - i) = abs (y - j) && x < i)
  |> debug List.length
  |> List.map (fun ((i, j), (x, y)) -> (min i x, max i x, min j y, max j y))
  |> List.sort compare
  |> unhaskell
  |> print_int
  |> print_newline





