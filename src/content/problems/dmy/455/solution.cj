import std.env.*
import std.convert.*

func gcd0(a: Int64, b: Int64): Int64 {
    var x = a
    var y = b
    while (y != 0) {
        let t = x % y
        x = y
        y = t
    }
    return x
}

func solve(reader: ConsoleReader) {
    let mab = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let m = mab[0]
    let a = mab[1]
    let b = mab[2]
    var d = (b - a) % m
    if (d < 0) {
        d += m
    }
    var s = d
    if (m - d < s) {
        s = m - d
    }
    let g = gcd0(m, s)
    let n = m / g
    if (n % 2 == 1) {
        println(n)
    } else {
        println("-1")
    }
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        solve(reader)
    }
}
