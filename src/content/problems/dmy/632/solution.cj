import std.env.*
import std.convert.*

func solve(reader: ConsoleReader) {
    let vals = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let a = vals[0] % 10
    let b = vals[1]
    let c = vals[2]
    var x: Int64 = 1
    for (_ in 0..b) {
        x = (x * a) % 10
    }
    if (x == c) {
        println("Yes")
    } else {
        println("No")
    }
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        solve(reader)
    }
}
