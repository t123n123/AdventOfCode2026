use std::{
    collections::{HashMap, HashSet, VecDeque},
    io,
};

fn part1(graph: &HashMap<i32, Vec<i32>>) {
    let mut frontier = VecDeque::new();
    let mut visited = HashSet::new();

    for &x in graph.keys() {
        if graph[&x].len() == 2 {
            frontier.push_back(x);
            println!("edge: {}", x);
        }
    }

    let mut p = 0;

    while !frontier.is_empty() {
        p = frontier.pop_front().unwrap();

        for &n in &graph[&p] {
            if !visited.contains(&n) {
                visited.insert(n);
                frontier.push_back(n);
            }
        }
    }

    println!("{}", p);
}

fn part2(graph: &HashMap<i32, Vec<i32>>) {
    let mut frontier = VecDeque::new();
    let mut visited = HashMap::new();



    for &x in graph.keys() {
        if graph[&x].len() == 2 {
            frontier.clear();
            visited.clear();

            frontier.push_back(x);
            visited.insert(x, 0);

            while !frontier.is_empty() {
                let p = frontier.pop_front().unwrap();
                let w: usize = visited[&p];


                for j in vec![1, 2, 3, 2026] {
                    if p == j {
                        println!("corn:{} goal:{} dist:{}", x, j, w);
                    }
                }

                for &n in &graph[&p] {
                    if !visited.contains_key(&n) {
                        visited.insert(n, w + 1);
                        frontier.push_back(n);
                    }
                }
            }
        }
    }
}

pub fn day6() {
    let input = io::stdin().lines().map(|l| l.unwrap());

    let mut graph: HashMap<i32, Vec<i32>> = HashMap::new();
    for line in input {
        let nums: Vec<i32> = line.split(['-', ',']).map(|s| s.parse().unwrap()).collect();
        let x = nums[0];

        let entry = graph.entry(x).or_insert(Vec::new());
        entry.extend_from_slice(&nums[1..]);
        for &y in &nums[1..] {
            graph.entry(y).or_insert(Vec::new()).push(x);
        }
    }

    part1(&graph);
    part2(&graph);
}

// 13, 36 -> 47, 30
// 31, 7  -> 29, 59
// 4 , 31 -> 56, 35
// 26, 16 -> ??, ??