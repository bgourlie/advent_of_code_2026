import std;
import os;
import dictionary;

struct Pair { num: u64, count: u64 }

fn main() {
    var bytes: u8[>..] = [];
    guard read_file("/Users/brian/Repos/coding_exercises/01_input.txt", bytes) else {
        print("Couldn't read input");
        return;
    }

    let nums: u64[>..] = [];
    bytes.each_split('\n') {
        const val, success = it.parse_uint();
        if (success) { nums.push(val) }
    }

    let counts = dictionary<u64, u64> {};
    for num in nums {
        counts.update(num, 0) { it += 1; }
    }

    let pairs: Pair[>..] = [];
    counts.each() { k, v => pairs.push(Pair { num: k, count: v }) };
    pairs.sort() { a, b => a.count > b.count };
    print(pairs[0].num * pairs[1].num * pairs[2].num);
}
