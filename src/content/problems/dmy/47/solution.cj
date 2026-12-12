import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let p = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let np1 = n + 1
    let pos = Array<Int64>(np1, { _ => 0 })
    for (i in 0..np1) {
        pos[p[i]] = i + 1
    }
    let mx = Array<Int64>(np1, { _ => 0 })
    let mn = Array<Int64>(np1, { _ => 0 })
    mx[0] = pos[0]
    mn[0] = pos[0]
    for (i in 1..np1) {
        mx[i] = if (pos[i] > mx[i - 1]) { pos[i] } else { mx[i - 1] }
        mn[i] = if (pos[i] < mn[i - 1]) { pos[i] } else { mn[i - 1] }
    }
    let L = np1
    let total = L * (L + 1) / 2
    var prev = total
    for (i in 0..=n) {
        let nxt = mn[i] * (L - mx[i] + 1)
        print(prev - nxt)
        if (i < n) {
            print(" ")
        }
        prev = nxt
    }
    println()
}
