import std.env.*
import std.convert.*

let reader = getStdIn()

func solve(): Unit {
    let abnk = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let a = abnk[0]
    let b = abnk[1]
    let n = abnk[2]
    let k = abnk[3]
    var ok = false
    if (a == b) {
        ok = (k == n * a)
    } else {
        let num = k - n * b
        let den = a - b
        if (num % den == 0) {
            let i = num / den
            ok = (0 <= i && i <= n)
        }
    }
    println(if (ok) { "YES" } else { "NO" })
}

main() {
    let t = Int64.parse(reader.readln().getOrThrow())
    for (i in 0..t) {
        solve()
    }
}
