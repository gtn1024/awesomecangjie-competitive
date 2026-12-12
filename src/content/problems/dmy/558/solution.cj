import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let t = first[1]
    let lim = t - 1
    let neg: Int64 = -1000000000000000
    let nn = n
    let limv = lim
    var dp0 = Array<Int64>(limv + 1, { _ => neg })
    var dp1 = Array<Int64>(limv + 1, { _ => neg })
    dp0[0] = 0
    for (_ in 0..nn) {
        let ab = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let a = ab[0]
        let b = ab[1]
        var j = limv
        while (j >= 0) {
            var best = dp1[j]
            let v0 = dp0[j] + b
            if (v0 > best) {
                best = v0
            }
            if (j >= a) {
                let v1 = dp0[j - a] + b
                if (v1 > best) {
                    best = v1
                }
                let v2 = dp1[j - a] + b
                if (v2 > best) {
                    best = v2
                }
            }
            dp1[j] = best
            if (j >= a) {
                let w = dp0[j - a] + b
                if (w > dp0[j]) {
                    dp0[j] = w
                }
            }
            j -= 1
        }
    }
    var ans: Int64 = 0
    for (j in 0..=limv) {
        if (dp1[j] > ans) {
            ans = dp1[j]
        }
    }
    println(ans)
}
