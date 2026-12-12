import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let a = line[0]
        let b = line[1]
        let c = line[2]
        var any = false
        if (a == b) {
            println("a-b")
            any = true
        }
        if (a == c) {
            println("a-c")
            any = true
        }
        if (b == c) {
            println("b-c")
            any = true
        }
        if (!any) {
            println("No")
        }
    }
}
