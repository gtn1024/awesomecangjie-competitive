import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let s = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let S = s[0]
    let K = s[1]
    let T = s[2]
    let r = (T - S) % K
    println(if (r == 0) { 0 } else { K - r })
}
