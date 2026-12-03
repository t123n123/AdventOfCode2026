
let colors = ['r'; 'o'; 'y'; 'g'; 'b'; 'v'] 

let color_map x = match x with 
  | 'o' -> 1
  | 'y' -> 2
  | 'g' -> 3
  | 'b' -> 4
  | 'v' -> 5
  | 'r' -> 6
  | _ -> failwith "unreachable"

let () = 
  In_channel.input_all stdin
    |> String.to_seq
    |> List.of_seq
    |> 
    (if List.nth (Array.to_list Sys.argv) 1 = "1" 
      then Fun.id 
      else List.sort (fun x y -> compare (color_map y) (color_map x))
    )
    |> List.fold_left
      (fun x y -> x 
        |> Seq.drop 1
        |> Seq.drop_while (fun (i, z) -> z != y)
      )
      (
      ((Seq.empty |> (List.fold_right Seq.cons colors)) |> Seq.cycle) |>
      (0 |> Seq.ints |> Seq.zip)
   
   )
    |> Seq.uncons
    |> Option.get
    |> fst
    |> fst
    |> print_int
