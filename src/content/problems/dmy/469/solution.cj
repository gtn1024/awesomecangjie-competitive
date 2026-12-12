import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let a = parts[0]
    let b = parts[1]
    let s = parts[2]
    let total = a + b
    let recorded = if (total < s) { total } else { s }
    let overflow = if (total > s) { total - s } else { 0 }
    println("${recorded} ${overflow}")
}
