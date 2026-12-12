import std.collection.*
import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    var x = n
    var i: Int64 = 2
    let factors = ArrayList<Int64>()
    while (i * i <= x) {
        if (x % i == 0) {
            factors.add(i)
            while (x % i == 0) {
                x = x / i
            }
        }
        i = i + 1
    }
    if (x > 1) {
        factors.add(x)
    }
    if (factors.size < 2) {
        println(-1)
    } else {
        println(factors[factors.size - 2])
    }
}
