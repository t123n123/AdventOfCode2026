let part is_part_one = 
    In_channel.input_all stdin
    |> String.split_on_char '\n'
    |> List.map int_of_string
    |> fun nums -> List.fold_left 
        (fun f x -> fun t -> if t = x then (f t) + 1 else f t) 
        (fun x -> 0) 
        nums 
    |> Fun.flip List.map nums
    |> Fun.flip List.combine nums 
    |> List.sort_uniq compare
    |> (if is_part_one then List.rev else Fun.id)
    |> List.take 3
    |> List.map snd
    |> List.nth
    |> List.map
    |> fun x -> x [0; 1; 2]
    |> List.fold_left ( * ) 1

let () = Sys.argv
    |> Array.to_list
    |> Fun.flip List.nth 1
    |> (=) "1"
    |> part
    |> print_int