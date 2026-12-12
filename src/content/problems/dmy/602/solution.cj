import std.env.*
import std.convert.*
import std.sort.*
import std.collection.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]
    var a = Array<Int64>(0, { _ => 0 })
    if (m > 0) {
        a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        sort(a)
    }
    let lens = ArrayList<Int64>()
    var prev: Int64 = 0
    for (x in a) {
        let l = x - prev - 1
        if (l > 0) {
            lens.add(l)
        }
        prev = x
    }
    let last = n - prev
    if (last > 0) {
        lens.add(last)
    }
    if (lens.size == 0) {
        println(0)
    } else {
        var mn = lens[0]
        for (l in lens) {
            if (l < mn) {
                mn = l
            }
        }
        var ans: Int64 = 0
        for (l in lens) {
            ans += (l + mn - 1) / mn
        }
        println(ans)
    }
}
