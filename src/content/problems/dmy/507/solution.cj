import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    reader.readln().getOrThrow()
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let x = Int64.parse(reader.readln().getOrThrow())
    let m = Int64.parse(reader.readln().getOrThrow())
    let size = x + 1
    let good = Array<Bool>(size, { _ => true })
    if (m > 0) {
        let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        for (v in b) {
            good[v] = false
        }
    }
    let reach = Array<Bool>(size, { _ => false })
    reach[0] = true
    var pos: Int64 = 1
    while (pos <= x) {
        if (good[pos]) {
            for (v in a) {
                if (v <= pos && reach[pos - v]) {
                    reach[pos] = true
                }
            }
        }
        pos += 1
    }
    if (reach[x]) {
        println("Yes")
    } else {
        println("No")
    }
}
