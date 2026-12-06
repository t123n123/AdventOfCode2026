use std::{collections::HashSet, io};


pub fn day3() {
    let input = io::stdin().lines().map(|l| l.unwrap());
    let mut res = 0;
    let mut points = HashSet::new();
    for (x, line) in input.enumerate() {
        let x : i32 = x as i32;
        for (y, char) in line.chars().enumerate() {
            let y = y as i32;
            if char == '#' {
                for (xp, yp) in &points {
                    if (x + y + xp + yp) % 2 == 0 {
                        // x=10, y=30
                        // xp=4, yp=26

                        // 
                        let (x1, y1) = ((x + y + xp - yp)/2, (y + yp + xp - x)/2);
                        let (x2, y2) = ((x - y + xp + yp)/2, (y + yp - xp + x)/2);

                        if points.contains(&(x1, y1)) && points.contains(&(x2, y2)) {
                            println!("{x},{y} {x1},{y1} {xp},{yp} {x2},{y2}");
                            res += 1;
                        }
                    }
                }
                points.insert((x, y));
            }
        }
    }

    println!("{res}");
}