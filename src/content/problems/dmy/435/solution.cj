import std.env.*
import std.convert.*

func solve(reader: ConsoleReader): Unit {
    let x = Int64.parse(reader.readln().getOrThrow())
    if (x >= 3) {
        println("Yes")
        println(x - 1)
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
