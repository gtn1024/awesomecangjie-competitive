import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let X = first[1]
    let bad = Array<Bool>(X + 1, { _ => false })
    if (n > 0) {
        let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        for (ai in a) {
            var k = ai
            while (k <= X) {
                bad[k] = true
                k += ai
            }
        }
    }
    var ans = 0
    var i = 1
    while (i <= X) {
        if (!bad[i]) {
            ans++
        }
        i++
    }
    println(ans)
}
