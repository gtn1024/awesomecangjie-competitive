import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let line0 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = line0[0]
    let m = line0[1]
    let head = Array<Int64>(n, { _ => 0 })
    let tail = Array<Int64>(n, { _ => 0 })
    for (i in 0..n) {
        let s = reader.readln().getOrThrow().toRuneArray()
        head[i] = Int64(UInt32(s[0]) - UInt32(r'a'))
        tail[i] = Int64(UInt32(s[s.size - 1]) - UInt32(r'a'))
    }
    let pre = Array<Int64>(26, { _ => 0 })
    let suf = Array<Int64>(26, { _ => 0 })
    for (_ in 0..m) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let f = Int64.parse(line[0])
        let c = Int64(UInt32(line[1].toRuneArray()[0]) - UInt32(r'a'))
        if (f == 1) {
            pre[c] = pre[c] + 1
        } else {
            suf[c] = suf[c] + 1
        }
    }
    for (i in 0..n) {
        if (i > 0) {
            print(" ")
        }
        print(pre[head[i]] + suf[tail[i]])
    }
    println()
}
