import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let nn = n
    let size = 4001
    var cnt2 = Array<Int64>(size, { _ => 0 })
    var ans: Int64 = 0

    // Invariant at the start of each iteration with index k: cnt2 holds the
    // pair-sum counts of all (i, j) with i < j < k.
    // Initialize with the only pair whose right endpoint < 2, namely (0, 1).
    cnt2[a[0] + a[1]] = 1

    var k: Int64 = 2
    while (k <= nn - 2) {
        // query every l > k
        var l: Int64 = k + 1
        while (l < nn) {
            ans += cnt2[a[k] + a[l]]
            l += 1
        }
        // promote k: pairs whose right endpoint is k now join the prefix, so that
        // for the next k the invariant (i < j < k) still holds.
        var i: Int64 = 0
        while (i < k) {
            cnt2[a[i] + a[k]] += 1
            i += 1
        }
        k += 1
    }

    println(ans)
}
