import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var ans: Int64 = 0
    var i = 1
    while (i < n) {
        let d = a[i] - a[i - 1]
        var absd = d
        if (d < 0) {
            absd = -d
        }
        if (absd > ans) {
            ans = absd
        }
        i += 1
    }
    println(ans)
}
