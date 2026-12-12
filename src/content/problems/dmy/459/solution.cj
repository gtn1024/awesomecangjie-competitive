import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let k = first[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let maxCoord = 2001
    let present = Array<Bool>(maxCoord, { _ => false })
    for (v in a) {
        present[v] = true
    }

    var ans = 0
    var i = 1
    while (i < n - 1) {
        var x = a[0] + 1
        while (x < a[n - 1]) {
            if (!present[x]) {
                let b = Array<Int64>(n, { _ => 0 })
                var idx = 0
                var j = 0
                while (j < n) {
                    if (j == i) {
                        b[idx] = x
                    } else {
                        b[idx] = a[j]
                    }
                    idx += 1
                    j += 1
                }
                sort(b)
                var ok = true
                var t = 1
                while (t < n) {
                    if (b[t] - b[t - 1] > k) {
                        ok = false
                        break
                    }
                    t += 1
                }
                if (ok) {
                    ans += 1
                }
            }
            x += 1
        }
        i += 1
    }
    println(ans)
}
