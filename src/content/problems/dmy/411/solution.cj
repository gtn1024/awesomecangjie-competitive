import std.env.*
import std.convert.*
import std.sort.*

class Monster <: Comparable<Monster> {
    let t: Int64
    let x: Int64
    let y: Int64
    init(t: Int64, x: Int64, y: Int64) {
        this.t = t
        this.x = x
        this.y = y
    }
    public func compare(that: Monster): Ordering {
        if (t < that.t) {
            return Ordering.LT
        } else if (t > that.t) {
            return Ordering.GT
        } else {
            return Ordering.EQ
        }
    }
}

main() {
    let reader = getStdIn()
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line[0]
    var s = line[1]
    var monsters = Array<Monster>(n, { _ => Monster(0, 0, 0) })
    for (i in 0..n) {
        let l = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        monsters[i] = Monster(l[0], l[1], l[2])
    }
    sort(monsters)
    for (i in 0..n) {
        let m = monsters[i]
        if (s >= m.x) {
            s += m.y
        }
    }
    println(s)
}
