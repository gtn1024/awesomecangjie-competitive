import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    var ans: Int64 = 0
    var i = 0
    while (i < n - 1) {
        let ai = a[i]
        var k = i + 1
        while (k < n) {
            let ak = a[k]
            // 等价于 max(ai, ak) >= 2 * min(ai, ak)
            let lo = if (ai < ak) { ai } else { ak }
            let hi = if (ai < ak) { ak } else { ai }
            if (hi >= lo * 2) {
                ans = ans + (k - i - 1)
            }
            k = k + 1
        }
        i = i + 1
    }
    println(ans)
}
