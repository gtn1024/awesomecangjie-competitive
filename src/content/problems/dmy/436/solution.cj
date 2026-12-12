import std.convert.*
import std.env.*

func popcount(v0: Int64): Int64 {
    var v = v0
    v = v - ((v >> 1) & 0x5555555555555555)
    v = (v & 0x3333333333333333) + ((v >> 2) & 0x3333333333333333)
    v = (v + (v >> 4)) & 0x0F0F0F0F0F0F0F0F
    v = v + (v >> 8)
    v = v + (v >> 16)
    v = v + (v >> 32)
    return v & 0x7F
}

func solve(): Unit {
    let reader = getStdIn()
    var y = Int64.parse(reader.readln().getOrThrow())
    while (true) {
        var nx = y
        var pc: Int64 = 1
        if (y % 2 == 0) {
            pc = 2
        }
        while (pc <= 60) {
            let cand = (y + pc) / 2
            if (popcount(cand) == pc) {
                nx = cand
                break
            }
            pc = pc + 2
        }
        if (nx >= y) {
            break
        }
        y = nx
    }
    println(y)
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    var i = 0
    while (i < t) {
        solve()
        i = i + 1
    }
}
