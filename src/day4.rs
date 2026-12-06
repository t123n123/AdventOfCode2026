use std::io;

pub fn day4() {
    let input = io::stdin().lines().map(|l| l.unwrap());
    let mut res = 0;

    let mut input_part2 = String::new();

    for line in input {
        input_part2 += &line;
        res += fun_name(line);
    }

    let res2 = fun_name(input_part2);

    println!("{res}");
    println!("{res2}");
}

fn fun_name(line: String) -> usize {
    for i in 1..line.len()+1 {
        let mut instrs = vec!['?'; i];
        let mut correct = true;
        for (j, c) in line.chars().enumerate() {
            let x = j % i;
            if c == '?' { continue }
            if instrs[x] == c || instrs[x] == '?' {
                instrs[x] = c;
            } else {
                correct = false;
                break;
            }
        }

        if correct {
            return i;
        }
    }
    return 0;
}