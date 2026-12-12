import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let seen = Array<Bool>(n + 1, { _ => false })
    for (v in a) {
        if (v <= n) {
            seen[v] = true
        }
    }
    for (x in 0..(n + 1)) {
        if (!seen[x]) {
            println(x)
            return
        }
    }
}
