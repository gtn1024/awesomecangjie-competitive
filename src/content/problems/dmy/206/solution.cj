import std.console.*
import std.convert.*

func solve(reader: ConsoleReader): Unit {
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var n = line[0]
    let m = line[1]
    // 找到 n 落在第几位的段：d 位数段
    var d: Int64 = 1
    var mpow: Int64 = 1 // m^{d-1}
    while (true) {
        let md = mpow * m // m^d
        let count = md - mpow // d 位数的个数
        let seg = count * 2 * d // 这一段总位数
        if (n <= seg) {
            break
        }
        n -= seg
        mpow = md
        d++
    }
    let dd = d
    let width = 2 * dd
    let t = (n - 1) / width // 段内第 t 个 d 位数（0-indexed）
    let offset = (n - 1) % width // 在 S+S_rev 中的 0-indexed 位置
    let k = mpow + t
    // k 在 m 进制下的 d 位表示（高位在前）
    let digits = Array<Int64>(dd, { _ => 0 })
    var i = dd - 1
    var kk = k
    while (i >= 0) {
        digits[i] = kk % m
        kk /= m
        i--
    }
    var idx: Int64
    if (offset < dd) {
        idx = offset
    } else {
        idx = 2 * dd - 1 - offset
    }
    println(digits[idx])
}

main() {
    let reader = Console.stdIn
    let tt = Int64.parse(reader.readln().getOrThrow())
    var i: Int64 = 0
    while (i < tt) {
        solve(reader)
        i++
    }
}
