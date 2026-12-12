import std.env.*
import std.convert.*

const NEG: Int64 = -(1 << 60)
const INF: Int64 = 1 << 60

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let l = Array<Int64>(n + 2, { _ => 0 })
    let r = Array<Int64>(n + 2, { _ => 0 })
    var i: Int64 = 1
    while (i <= n) {
        let p = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ s: String => Int64.parse(s) })
        l[i] = p[0]
        r[i] = p[1]
        i += 1
    }
    // pm[i] = max_{q<=i}(l_q - q)，firstBad 为最早使前缀不可行的位置
    let pm = Array<Int64>(n + 2, { _ => 0 })
    pm[0] = NEG
    var firstBad: Int64 = n + 1
    i = 1
    while (i <= n) {
        let a = l[i] - i
        let v = if (pm[i - 1] > a) { pm[i - 1] } else { a }
        pm[i] = v
        if (firstBad == n + 1 && v > r[i] - i) {
            firstBad = i
        }
        i += 1
    }
    // sm[i] = min_{q>=i}(r_q - q)，lastBad 为最晚使后缀不可行的起始位置
    let sm = Array<Int64>(n + 3, { _ => 0 })
    sm[n + 1] = INF
    var lastBad: Int64 = 0
    i = n
    while (i >= 1) {
        let b = r[i] - i
        sm[i] = if (sm[i + 1] < b) { sm[i + 1] } else { b }
        if (l[i] - i > sm[i]) {
            if (lastBad < i) {
                lastBad = i
            }
        }
        i -= 1
    }
    var cnt: Int64 = 0
    var k: Int64 = 1
    while (k < n) {
        var ok = k <= firstBad
        if (ok) {
            let base = (k - 1) + pm[k - 1]
            let u = if (l[k + 1] > base + 1) { l[k + 1] } else { base + 1 }
            ok = u <= r[k + 1]
            if (ok) {
                let v = if (l[k] > u + 1) { l[k] } else { u + 1 }
                ok = v <= r[k]
                if (ok && k + 2 <= n) {
                    ok = k + 2 > lastBad && v - (k + 1) <= sm[k + 2]
                }
            }
        }
        if (ok) {
            cnt += 1
        }
        k += 1
    }
    println(cnt)
}
