import std.env.*
import std.convert.*

func solve(s: Array<Rune>) {
    let n = s.size
    var cnt: Int64 = 0
    var idx1: Int64 = -10
    var idx2: Int64 = -10
    var ch1: Int64 = -1
    var ch2: Int64 = -1
    for (i in 0..n) {
        let c = Int64(UInt32(s[i])) - 97
        if ((i - idx1 <= 2 && c == ch1) || (i - idx2 <= 2 && c == ch2)) {
            cnt += 1
        } else {
            idx2 = idx1
            ch2 = ch1
            idx1 = i
            ch1 = c
        }
    }
    println(cnt)
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let line = reader.readln().getOrThrow()
        var s = line.toRuneArray()
        solve(s)
    }
}
