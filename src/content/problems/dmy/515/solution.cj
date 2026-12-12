import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let L = Array<Int64>(6, { _ => 0 })
    let R = Array<Int64>(6, { _ => 0 })
    for (v in a) {
        R[v] += 1
    }
    var ans: Int64 = 0
    for (j in 0..n) {
        let y = a[j]
        R[y] -= 1
        for (x in 1..=5) {
            if (x <= y) {
                continue
            }
            for (z in 1..=5) {
                if (z <= y || z >= x) {
                    continue
                }
                if ((x + z) % y == 0) {
                    ans += L[x] * R[z]
                }
            }
        }
        L[y] += 1
    }
    println(ans)
}
