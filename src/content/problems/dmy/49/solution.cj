import std.collection.*
import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    var x = Int64.parse(reader.readln().getOrThrow())
    let digits = ArrayList<Int64>()
    if (x == 0) {
        println(0)
        return
    }
    while (x > 0) {
        digits.add(x % 6)
        x = x / 6
    }
    for (i in 0..digits.size) {
        print(digits[digits.size - 1 - i])
    }
    println()
}
