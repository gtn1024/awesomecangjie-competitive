import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line[0]
    let x = line[1]
    var cnt = 0
    for (_ in 0..n) {
        let ab = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        if (ab[0] == x || ab[1] == x) {
            cnt++
        }
    }
    println(cnt)
}
