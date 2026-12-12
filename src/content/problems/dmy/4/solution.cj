import std.env.*
import std.convert.*

const LOG = 31

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let stride = n + 1
    var f = Array<Int64>(LOG * stride, { _ => 0 })
    let t = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    for (i in 1..=n) {
        f[i] = t[i - 1]
    }
    for (j in 1..LOG) {
        let base = j * stride
        let prev = (j - 1) * stride
        for (i in 1..=n) {
            f[base + i] = f[prev + f[prev + i]]
        }
    }
    let q = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..q) {
        let sc = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
        var s = sc[0]
        var c = sc[1]
        var bit: Int64 = 0
        while (c > 0) {
            if ((c & 1) == 1) {
                s = f[bit * stride + s]
            }
            c >>= 1
            bit += 1
        }
        println(s)
    }
}
