import std.env.*
import std.convert.*
import std.sort.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    sort(a)
    var ans: Int64 = 0
    var i: Int64 = 0
    while (i < n) {
        var j = i
        while (j < n && a[j] == a[i]) {
            j += 1
        }
        let c = j - i
        if (c >= 3) {
            ans += c * (c - 1) * (c - 2) / 6
        }
        i = j
    }
    println(ans)
}
