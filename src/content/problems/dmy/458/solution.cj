import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    let ch = s.toRuneArray()

    var ans: Int64 = 0
    // 枚举被取出并移到末尾的位置 i
    for (i in 0..n) {
        var prev: Int64 = -1
        var cur: Int64 = 0
        for (j in 0..n) {
            if (j == i) {
                continue
            }
            let c = Int64(UInt32(ch[j]))
            if (c == prev) {
                cur += 1
            }
            prev = c
        }
        let last = Int64(UInt32(ch[i]))
        if (last == prev) {
            cur += 1
        }
        if (cur > ans) {
            ans = cur
        }
    }
    println(ans)
}
