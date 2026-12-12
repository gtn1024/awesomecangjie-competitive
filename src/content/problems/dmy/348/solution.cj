import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = a[0]
    let x = a[1]
    println((n - n / 4) * x)
}
