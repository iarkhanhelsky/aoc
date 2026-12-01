use std::{collections::HashMap, vec};

pub fn run(input: &str) -> Vec<String> {
    let mut freqs = HashMap::<i32, usize>::new();
    for l in input.lines() {
        let v = l.parse::<i32>().unwrap();
        *freqs.entry(v).or_default() += 1;
    }

    let mut ranked: Vec<_> = freqs.into_iter().collect();
    ranked.sort_by_key(|e| e.1);

    let extr = |&(n, _)| i64::from(n);

    let most_common: i64 = ranked.iter().rev().take(3).map(extr).product();
    let least_common: i64 = ranked.iter().take(3).map(extr).product();

    vec![most_common.to_string(), least_common.to_string()]
}
