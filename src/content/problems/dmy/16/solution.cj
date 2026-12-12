import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    sort(a)
    var ans: Int64 = 0
    for (i in 0..n) {
        var k = i + 2
        for (j in (i + 1)..(n - 1)) {
            if (k <= j) {
                k = j + 1
            }
            while (k < n && a[i] + a[j] > a[k]) {
                k += 1
            }
            ans += k - j - 1
        }
    }
    println(ans)
}
