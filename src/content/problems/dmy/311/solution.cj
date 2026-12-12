import std.collection.*
import std.convert.*
import std.env.*
import std.sort.*

main(): Int64 {
    let reader = getStdIn()
    let hdr = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = hdr[0]
    let D = hdr[1]
    let k = hdr[2]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var needs = ArrayList<Int64>(0)
    var i = 0
    while (i < n) {
        if (b[i] <= D) {
            var need = b[i] - a[i]
            if (need < 0) {
                need = 0
            }
            needs.add(need)
        }
        i++
    }
    if (Int64(needs.size) < k) {
        println("-1")
        return 0
    }
    sort(needs)
    println("${needs[k - 1]}")
    return 0
}
