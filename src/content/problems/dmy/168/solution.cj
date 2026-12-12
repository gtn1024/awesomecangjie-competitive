import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let x1 = a[0]
        let y1 = a[1]
        let x2 = a[2]
        let y2 = a[3]
        if (x1 * x2 + y1 * y2 == 0) {
            println("Yes")
        } else {
            println("No")
        }
    }
}
