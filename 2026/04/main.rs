mod solution;

use std::io::{self, Read};
use std::time::Instant;

fn main() -> Result<(), Box<dyn std::error::Error>> {
    let paths: Vec<_> = std::env::args().skip(1).collect();
    let mut input = String::new();

    if paths.is_empty() {
        io::stdin().read_to_string(&mut input)?;
    } else {
        for path in paths {
            if path == "-" {
                io::stdin().read_to_string(&mut input)?;
            } else {
                input.push_str(&std::fs::read_to_string(path)?);
            }
        }
    }

    let started = Instant::now();
    for answer in solution::run(&input) {
        println!("{answer}");
    }
    eprintln!("Elapsed: {:?}", started.elapsed());

    Ok(())
}
