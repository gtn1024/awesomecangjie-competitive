import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow().split(" ", removeEmpty: true)[0])
    let p = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ s => Int64.parse(s) })
    let xy = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ s => Int64.parse(s) })
    let x = xy[0]
    let y = xy[1]
    let nn = n
    var cur = Array<Int64>(nn, { i => p[i] })
    var vx: Array<Int64> = Array<Int64>(nn, { _ => 0 })
    var vy: Array<Int64> = Array<Int64>(nn, { _ => 0 })
    var hi = x
    if (y > hi) {
        hi = y
    }
    if (x == 1) {
        var i = 0
        while (i < nn) {
            vx[i] = cur[i]
            i += 1
        }
    }
    if (y == 1) {
        var i = 0
        while (i < nn) {
            vy[i] = cur[i]
            i += 1
        }
    }
    var k = 2
    while (k <= hi) {
        let prev = cur
        cur = Array<Int64>(nn, { i => prev[p[i] - 1] })
        if (k == x) {
            var i = 0
            while (i < nn) {
                vx[i] = cur[i]
                i += 1
            }
        }
        if (k == y) {
            var i = 0
            while (i < nn) {
                vy[i] = cur[i]
                i += 1
            }
        }
        k += 1
    }
    var i = 0
    var res = "="
    while (i < nn) {
        if (vx[i] < vy[i]) {
            res = "<"
            break
        } else if (vx[i] > vy[i]) {
            res = ">"
            break
        }
        i += 1
    }
    println(res)
}
