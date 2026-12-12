import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var total: Int64 = 0
    var mx: Int64 = a[0]
    for (x in a) {
        total += x
        if (x > mx) { mx = x }
    }
    sort(a)
    var ans: Int64 = -1
    // 情况 1：所有队伍都是双人队，S = 2*total/n，必须 > mx
    if (n % 2 == 0) {
        let s2 = 2 * total
        if (s2 % n == 0) {
            let s = s2 / n
            if (s > mx) {
                var ok = true
                var i: Int64 = 0
                var j: Int64 = n - 1
                while (i < j) {
                    if (a[i] + a[j] != s) { ok = false }
                    i += 1
                    j -= 1
                }
                if (ok) { ans = n / 2 }
            }
        }
    }
    // 情况 2：S = mx，等于 mx 的为单队伍，其余配对
    if (ans < 0 && total % mx == 0) {
        let s = mx
        var cntMx: Int64 = 0
        var ok = true
        var i: Int64 = 0
        var j: Int64 = n - 1
        while (i < j) {
            if (a[j] == s) {
                cntMx += 1
                j -= 1
            } else if (a[i] + a[j] == s) {
                i += 1
                j -= 1
            } else {
                ok = false
                break
            }
        }
        if (i == j) {
            if (a[i] == s) { cntMx += 1 } else { ok = false }
        }
        if (ok) { ans = (n + cntMx) / 2 }
    }
    println(ans)
}
