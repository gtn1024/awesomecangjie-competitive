import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = n / 100
    let b = n / 10 % 10
    let c = n % 10
    println((222 * (a + b + c)).toString())
}
