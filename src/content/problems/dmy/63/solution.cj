import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let v = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let v0 = v[0]
    let a = v[1]
    let v1 = v[2]
    let t = v[3]
    let den = 2 * a
    let t1num = v1 - v0
    let num = if (t1num >= a * t) {
        den * v0 * t + a * a * t * t
    } else {
        (v1 * v1 - v0 * v0) + den * v1 * t - 2 * v1 * (v1 - v0)
    }
    var scaled = num * 1000
    var milli: Int64
    if (scaled >= 0) {
        milli = (scaled + den / 2) / den
    } else {
        milli = (scaled - den / 2) / den
    }
    let sign = if (milli < 0) { milli = -milli; "-" } else { "" }
    let intpart = milli / 1000
    let frac = milli % 1000
    let f2 = frac / 100
    let f1 = (frac / 10) % 10
    let f0 = frac % 10
    println("${sign}${intpart}.${f2}${f1}${f0}")
}
