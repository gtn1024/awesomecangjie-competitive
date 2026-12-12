import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    var total: Int64 = 0
    let gain = Array<Int64>(Int64(n), { _ => 0 })
    for (i in 0..n) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let a = Int64.parse(parts[0])
        let b = Int64.parse(parts[1])
        total += a
        gain[i] = 2 * a + b
    }
    sort(gain, descending: true)
    var diff: Int64 = 0
    var ans: Int64 = 0
    for (i in 0..n) {
        if (diff > total) {
            break
        }
        diff += gain[i]
        ans += 1
    }
    println(ans)
}
