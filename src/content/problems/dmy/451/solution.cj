import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let n = Int64.parse(reader.readln().getOrThrow())
        if (n == 1) {
            println(1)
        } else {
            println(n * n * n - (n - 2) * (n - 2) * (n - 2))
        }
    }
}
