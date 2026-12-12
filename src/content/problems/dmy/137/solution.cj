import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let k = parts[1]
        let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        var c = 0
        for (x in a) {
            if (x == 1) {
                c += 1
            }
        }
        if (k >= Int64(c) && ((k - Int64(c)) % 2 == 0)) {
            println("Yes")
        } else {
            println("No")
        }
    }
}
