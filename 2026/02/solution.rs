use std::{collections::HashMap, usize};

const WAYPOINTS: &str = "roygbv";

pub fn run(input: &str) -> Vec<String> {
    let waypoints: Vec<_> = WAYPOINTS.chars().collect();
    let mut positions: HashMap<char, usize> = HashMap::new();
    for i in 0..waypoints.len() {
        positions.insert(waypoints[i], i);
    }

    let mut r = Vec::new();
    for line in input.lines() {
        let mut remaining: Vec<_> = line.chars().map(|c| positions[&c]).collect();
        let mut current = positions[&'r'];
        let mut sum = 0;
        while remaining.len() > 0 {
            let next = remaining.pop().unwrap();
            sum += (waypoints.len() + next - current - 1) % waypoints.len() + 1;
        }
        r.push(sum.to_string());
    }

    for line in input.lines() {
        let mut remaining: Vec<_> = line.chars().map(|color| positions[&color]).collect();

        let mut current = positions[&'r'];
        let mut sum = 0;

        while !remaining.is_empty() {
            remaining.sort_by_key(|&next| dist(current, next));

            let next = remaining.pop().unwrap();
            sum += dist(current, next);
            current = next;
        }
        r.push(sum.to_string());
    }

    return r;
}

fn dist(i: usize, j: usize) -> usize {
    (WAYPOINTS.len() + j - i - 1) % WAYPOINTS.len() + 1
}
