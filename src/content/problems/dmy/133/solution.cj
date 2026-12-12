import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    let pow26 = Array<Int64>(6, { _ => 0 })
    pow26[0] = 1
    for (i in 1..6) {
        pow26[i] = pow26[i - 1] * 26
    }
    let vals = Array<Int64>(nn, { _ => 0 })
    for (i in 0..nn) {
        let s = reader.readln().getOrThrow()
        let runes = s.toRuneArray()
        let len = runes.size
        let rv = Array<Int64>(len, { _ => 0 })
        for (k in 0..len) {
            rv[k] = Int64(UInt32(runes[k])) - 96
        }
        var best = Int64.Max
        for (k in 0..len) {
            var v: Int64 = 0
            for (t in 0..len) {
                v = v * 26 + rv[(k + t) % len]
            }
            if (v < best) {
                best = v
            }
        }
        vals[i] = best
    }
    sort(vals)
    var ans: Int64 = 0
    var i: Int64 = 0
    while (i < nn) {
        var j: Int64 = i
        while (j < nn && vals[j] == vals[i]) {
            j += 1
        }
        let c = j - i
        ans += c * (c - 1) / 2
        i = j
    }
    println(ans)
}
