import std.console.*
import std.convert.*

func solve(reader: ConsoleReader): Int64 {
    let s = reader.readln().getOrThrow()
    var oddSum: Int64 = 0
    var evenSum: Int64 = 0
    for (i in 0..13) {
        let d = Int64(UInt32(s.toRuneArray()[i]) - UInt32(r'0'))
        if (i % 2 == 0) {
            oddSum += d
        } else {
            evenSum += d
        }
    }
    let c1 = oddSum * 3
    let c2 = evenSum
    return (c1 + c2) % 10
}

main() {
    let reader = Console.stdIn
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        println(solve(reader))
    }
}
