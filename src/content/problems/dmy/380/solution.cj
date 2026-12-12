import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = nm[0]
    let m = nm[1]
    var g = Array<String>(n, { _ => "" })
    for (i in 0..n) {
        g[i] = reader.readln().getOrThrow()
    }
    var ans: Int64 = 0
    for (i in 0..n) {
        for (j in 0..m) {
            if (g[i][j] != UInt8(0x23)) {
                continue
            }
            var cnt: Int64 = 0
            if (i > 0 && g[i - 1][j] == UInt8(0x23)) {
                cnt = cnt + 1
            }
            if (i + 1 < n && g[i + 1][j] == UInt8(0x23)) {
                cnt = cnt + 1
            }
            if (j > 0 && g[i][j - 1] == UInt8(0x23)) {
                cnt = cnt + 1
            }
            if (j + 1 < m && g[i][j + 1] == UInt8(0x23)) {
                cnt = cnt + 1
            }
            if (cnt == 1) {
                ans = ans + 1
            }
        }
    }
    println(ans)
}
