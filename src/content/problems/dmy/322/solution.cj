import std.console.*
import std.convert.*

func solve(reader: ConsoleReader): Unit {
    let values = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let a = values[0]
    let b = values[1]
    if (b >= 2 * a) {
        println("NOI")
    } else {
        println("NOIP")
    }
}

main() {
    let reader = Console.stdIn
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        solve(reader)
    }
}
