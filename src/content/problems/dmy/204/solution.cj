import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let header = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = header[0]
    let x = header[1]
    let y = header[2]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var ans: Int64 = 0
    var i = 0
    while (i < n) {
        let v = a[i]
        let mx = v % x == 0
        let my = v % y == 0
        if (mx && my) {
            ans += 4
        } else if (mx || my) {
            ans += 2
        }
        i++
    }
    println(ans)
}
