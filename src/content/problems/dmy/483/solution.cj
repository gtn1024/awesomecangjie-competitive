import std.env.*

main() {
    let reader = getStdIn()
    reader.readln()
    let s = reader.readln().getOrThrow()
    var appear = Array<Bool>(26, { _ => false })
    for (ch in s) {
        appear[Int64(ch) - 65] = true
    }
    var ans: Int64 = 0
    var c: Int64 = 0
    while (c < 26) {
        if (appear[c]) {
            let del = UInt8(65 + c)
            var prev: Int64 = -1
            var cur: Int64 = 0
            for (ch in s) {
                if (ch != del) {
                    let v = Int64(ch)
                    if (v == prev) {
                        cur += 1
                    }
                    prev = v
                }
            }
            if (cur > ans) {
                ans = cur
            }
        }
        c += 1
    }
    println(ans)
}
