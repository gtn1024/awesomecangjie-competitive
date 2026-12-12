import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let nn = n
    var ans: Int64 = 0
    var i = 0
    while (i < nn / 2) {
        if (s[i] != s[nn - 1 - i]) {
            let x = a[i]
            let y = a[nn - 1 - i]
            if (x < y) {
                ans += x
            } else {
                ans += y
            }
        }
        i++
    }
    println(ans)
}
