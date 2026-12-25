import std.env.*
import std.io.*
import std.convert.*

main() {
    let reader = StringReader(getStdIn())
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nm[0]
    let m = nm[1]
    let nn = n + 2
    var a = Array<Array<Bool>>(nn, { _ => Array<Bool>(nn, { _ => false }) })
    for (_ in 0..m) {
        let rc = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let r = rc[0]
        let c = rc[1]
        a[r][c] = !a[r][c]
        a[r - 1][c] = !a[r - 1][c]
        a[r + 1][c] = !a[r + 1][c]
        a[r][c - 1] = !a[r][c - 1]
        a[r][c + 1] = !a[r][c + 1]
    }
    var cnt: Int64 = 0
    for (i in 1..=n) {
        for (j in 1..=n) {
            if (a[i][j]) {
                cnt += 1
            }
        }
    }
    println(cnt)
    for (i in 1..=n) {
        var sb = StringBuilder()
        for (j in 1..=n) {
            if (a[i][j]) {
                sb.append("#")
            } else {
                sb.append(".")
            }
        }
        println(sb.toString())
    }
}
