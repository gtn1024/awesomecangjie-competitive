import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let nm = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let m = nm[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let p = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var ans: Int64 = 0
    for (_ in 0..m) {
        let q = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let x = q[0] - 1
        let y = q[1] - 1
        let b = q[2]
        let cost = p[x] + p[y]
        let stockOk = if (x == y) { a[x] >= 2 } else { a[x] >= 1 && a[y] >= 1 }
        if (stockOk && cost <= b) {
            println("Yes")
            a[x] -= 1
            a[y] -= 1
            ans += cost
        } else {
            println("No")
        }
    }
    println(ans)
}
