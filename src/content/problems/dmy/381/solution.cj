import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = line[0]
    let m = line[1]
    let s = reader.readln().getOrThrow().toRuneArray()

    // pre[i] = number of 'o' in [0, i)
    let pre = Array<Int64>(n + 1, { _ => 0 })
    var i = 0
    while (i < n) {
        pre[i + 1] = pre[i] + (if (s[i] == r'o') { 1 } else { 0 })
        i += 1
    }
    // suf[i] = number of 'o' in [i, n)
    let suf = Array<Int64>(n + 1, { _ => 0 })
    var j = n
    while (j > 0) {
        j -= 1
        suf[j] = suf[j + 1] + (if (s[j] == r'o') { 1 } else { 0 })
    }

    var ans = pre[n] // not operating is also an option
    var r = 0
    while (r < n) {
        let l = if (r - m + 1 >= 0) { r - m + 1 } else { 0 }
        let lit = Int64(r - l + 1)
        let total = lit + pre[l] + suf[r + 1]
        if (total > ans) {
            ans = total
        }
        r += 1
    }
    println(ans)
}
