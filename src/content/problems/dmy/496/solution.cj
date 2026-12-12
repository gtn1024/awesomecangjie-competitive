import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    var da: Int64 = 0
    var db: Int64 = 0
    var dc: Int64 = 0
    var i: Int64 = 0
    while (i < n) {
        let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let na = max(db, dc) + a[0]
        let nb = max(da, dc) + a[1]
        let nc = max(da, db) + a[2]
        da = na
        db = nb
        dc = nc
        i += 1
    }
    println(max(da, max(db, dc)))
}
