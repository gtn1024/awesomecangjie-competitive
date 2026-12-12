import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let x = Int64.parse(reader.readln().getOrThrow())
    let a = x / 100
    let b = (x - a * 100) / 10
    let c = x % 10
    println(a + b * 10 + c * 100)
}
