import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = head[0]
    let s = head[1]
    let a = Array<Int64>(n, { _ => 0 })
    let b = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        a[i] = line[0]
        b[i] = line[1]
    }
    let m = s + 1
    let can = Array<Array<Bool>>(n + 1, { _ => Array<Bool>(m, { _ => false }) })
    can[0][0] = true
    for (i in 0..n) {
        let ai = a[i]
        let bi = b[i]
        for (j in 0..m) {
            if (can[i][j]) {
                if (j + ai < m) {
                    can[i + 1][j + ai] = true
                }
                if (j + bi < m) {
                    can[i + 1][j + bi] = true
                }
            }
        }
    }
    if (!can[n][s]) {
        println("No")
    } else {
        let pickFront = Array<Bool>(n, { _ => true })
        var cur = s
        var i = n - 1
        while (i >= 0) {
            if (cur >= a[i] && can[i][cur - a[i]]) {
                cur -= a[i]
            } else {
                pickFront[i] = false
                cur -= b[i]
            }
            i -= 1
        }
        let sb = StringBuilder()
        for (k in 0..n) {
            if (pickFront[k]) {
                sb.append(r'H')
            } else {
                sb.append(r'T')
            }
        }
        println("Yes")
        println(sb.toString())
    }
}
