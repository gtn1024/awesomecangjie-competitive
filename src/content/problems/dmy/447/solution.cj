import std.env.*
import std.convert.*

func solve(reader: ConsoleReader) {
    let n = Int64.parse(reader.readln().getOrThrow())
    if (n == 1) {
        reader.readln()
        println("0")
        return
    }
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let o = a[0]
    let e = a[1]
    var ok = true
    let nn = n
    for (i in 1..nn) {
        if (i % 2 == 0) {
            if (a[i] != o) {
                ok = false
            }
        } else {
            if (a[i] != e) {
                ok = false
            }
        }
    }
    if (!ok || e < o || (e - o) % 2 != 0) {
        println("-1")
        return
    }
    println(((e - o) / 2).toString())
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        solve(reader)
    }
}
