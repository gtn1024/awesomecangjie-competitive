import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let p = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ s: String => Int64.parse(s) })
    let nn = n
    var ans = Array<Int64>(nn, { _ => 0 })
    var stk = Array<Int64>(nn, { _ => 0 })
    var top: Int64 = 0
    var i: Int64 = 0
    while (i < nn) {
        while (top > 0 && p[stk[top - 1]] < p[i]) {
            top = top - 1
            let j = stk[top]
            ans[i] = ans[i] + (p[i] - p[j])
        }
        stk[top] = i
        top = top + 1
        i = i + 1
    }
    var k: Int64 = 0
    while (k < nn) {
        if (k > 0) {
            print(" ")
        }
        print(ans[k])
        k = k + 1
    }
    println()
}
