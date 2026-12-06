import std;
import os;

fn main() {
    var bytes: u8[>..] = [];
    var success = read_file("./02_input.txt", bytes);
    if !success {
        print("couldn't read input file");
    }

    const pattern = ['r', 'o', 'y', 'g', 'b', 'v'];
    var distance_traveled = 0;
    var cur_pos = 0;

    for instr in bytes {
        const instr_str = [instr];
        const rel_pos = cur_pos % pattern.len;
        const rel_next = pattern.position(instr);
        if rel_next == -1 { break };
        print("[", instr_str, "] cur_pos: ", cur_pos, " rel_pos: ", rel_pos, " rel_next: ", rel_next);
        if rel_next == rel_pos {
            cur_pos += pattern.len;
        } else if rel_next < rel_pos {
            cur_pos += (pattern.len - rel_pos) + rel_next;
        } else if rel_next > rel_pos {
            cur_pos += rel_next - rel_pos;
        }
    }

    print(cur_pos);
}
