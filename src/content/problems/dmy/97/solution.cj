import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let FULL: Int64 = 1000000
    var ans: Int64 = 0
    for (i in 0..n) {
        let real = b[i] + 10
        if (real > FULL) {
            continue
        }
        // 检查替换后序列保持非递增 b[i-1] >= b[i]（real 放在位置 i）
        var ok = true
        if (i > 0) {
            if (b[i - 1] < real) {
                ok = false
            }
        }
        if (ok && i < n - 1) {
            if (real < b[i + 1]) {
                ok = false
            }
        }
        if (ok) {
            ans += 1
        }
    }
    println(ans)
}
