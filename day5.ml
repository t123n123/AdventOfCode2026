let brackets f = 
  let _ = Parseff.char '[' in 
  let r = f () in 
  let _ = Parseff.char ']' in 
  r

let digit_button () = 
  let num = brackets Parseff.integer in 
  fun n -> n * 10 + num

let mul_button () =
  let mul_num () = 
    let _ = Parseff.char '*' in 
    let num = Parseff.integer () in 
    fun n -> n * num
  in 
    brackets mul_num

let div_button () = 
  let div_num () =
    let _ = Parseff.char '/' in 
    let num = Parseff.integer () in 
    fun n -> n / num
  in 
    brackets div_num

let change_button () = 
  let change_num () =
    let a = Parseff.any_char () in 
    let _ = Parseff.literal "->" in 
    let b = Parseff.any_char () in 
    fun n -> 
      Int.to_string n
      |> String.map (fun c -> if c = a then b else c)
      |> int_of_string
    in 
      brackets change_num

let octal_button () = 
  let octal_num () =
    let _ = Parseff.literal "oct" in 
    fun n -> 
      let oct = Printf.sprintf "%o" n in 
        int_of_string oct
    in
      brackets octal_num

let bksp_button () =
  let bksp_num () = 
    let _ = Parseff.literal "bksp" in 
    fun n -> n / 10
  in 
    brackets bksp_num

let button () = 
  let f = Parseff.one_of [digit_button; mul_button; div_button; change_button; octal_button; bksp_button] in 
  let _ = Parseff.skip_whitespace () in f

let buttons () = Parseff.many button

let input_buttons = 
  In_channel.input_line stdin
  |> Option.get
  |> fun s -> Parseff.parse s buttons
  |> Result.get_ok

module IntSet = Set.Make(Int)

let combine s fs = 
  List.fold_left IntSet.union s
  @@ List.map (fun f -> IntSet.map f s) fs
  |> IntSet.filter (fun n -> n < 10000)

let () = 
  let nums = IntSet.singleton 0 in 
  let nums = combine nums input_buttons in 
  let nums = combine nums input_buttons in 
  let nums = combine nums input_buttons in 
  let nums = combine nums input_buttons in 
  let nums = combine nums input_buttons in 
  let nums = combine nums input_buttons in 
  let nums = combine nums input_buttons in 
  let nums = combine nums input_buttons in 
  let nums = combine nums input_buttons in 
  let nums = combine nums input_buttons in 
  let nums = combine nums input_buttons in 
  let nums = combine nums input_buttons in 
  let nums = IntSet.to_list nums in
  print_int (List.fold_left (+) 0 nums)