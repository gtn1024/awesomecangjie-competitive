import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var ans: Int64 = 0
    var l = 0
    while (l < n) {
        var mx = a[l]
        var mn = a[l]
        var r = l
        while (r < n) {
            if (a[r] > mx) {
                mx = a[r]
            }
            if (a[r] < mn) {
                mn = a[r]
            }
            if (mx % mn == 0) {
                ans = ans + 1
            }
            r = r + 1
        }
        l = l + 1
    }
    println(ans)
}
