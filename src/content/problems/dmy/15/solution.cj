import std.env.*
import std.convert.*

func gcd(x: Int64, y: Int64): Int64 {
    var a = x
    var b = y
    while (b != 0) {
        let t = a % b
        a = b
        b = t
    }
    return a
}

main() {
    let reader = getStdIn()
    let ab = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let a = ab[0]
    let b = ab[1]
    let c = gcd(a, b)
    var ans: Int64 = 0
    var i: Int64 = 1
    while (i * i <= c) {
        if (c % i == 0) {
            ans += i
            if (i * i != c) {
                ans += c / i
            }
        }
        i += 1
    }
    println(ans)
}
