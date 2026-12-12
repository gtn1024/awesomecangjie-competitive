import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = head[0]
    let k = head[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let nn = n
    let lo = Array<Int64>(nn + 1, { _ => 0 })
    let hi = Array<Int64>(nn + 1, { _ => 0 })
    var ok = true
    for (i in 1..=n) {
        let ai = a[i - 1]
        var l = ai * i
        if (lo[i - 1] > l) {
            l = lo[i - 1]
        }
        var h = ai * i + i - 1
        if (hi[i - 1] + k < h) {
            h = hi[i - 1] + k
        }
        lo[i] = l
        hi[i] = h
        if (l > h) {
            ok = false
            break
        }
    }

    if (!ok) {
        println(-1)
    } else {
        let s = Array<Int64>(nn + 1, { _ => 0 })
        s[n] = hi[n]
        let b = Array<Int64>(nn, { _ => 0 })
        var i = n
        while (i >= 1) {
            var prev = hi[i - 1]
            if (s[i] < prev) {
                prev = s[i]
            }
            s[i - 1] = prev
            b[i - 1] = s[i] - prev
            i -= 1
        }
        let sb = StringBuilder()
        for (j in 0..n) {
            if (j > 0) {
                sb.append(" ")
            }
            sb.append(b[j])
        }
        println(sb.toString())
    }
}
