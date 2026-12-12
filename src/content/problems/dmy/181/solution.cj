import std.convert.*
import std.env.*
import std.sort.*

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let n = line[0]
        let m = line[1]
        if (m == 0) {
            reader.readln()
            println("Yes")
        } else {
            let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
            sort(a)
            var ok = true
            if (a[m - 1] == n) {
                ok = false
            }
            if (ok) {
                for (i in 0..m - 1) {
                    if (a[i + 1] - a[i] <= 1) {
                        ok = false
                        break
                    }
                }
            }
            println(if (ok) { "Yes" } else { "No" })
        }
    }
}
