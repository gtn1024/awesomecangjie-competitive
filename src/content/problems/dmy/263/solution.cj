import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    var a = Array<Int64>(nn, { _ => 0 })
    var b = Array<Int64>(nn, { _ => 0 })
    for (i in 0..nn) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        a[i] = line[0]
        b[i] = line[1]
    }
    var ans: Int64 = -1
    var x: Int64 = 0
    while (x <= 10000) {
        var ok = true
        for (i in 0..nn) {
            if (x % a[i] != b[i]) {
                ok = false
                break
            }
        }
        if (ok) {
            ans = x
            break
        }
        x += 1
    }
    println(ans)
}
