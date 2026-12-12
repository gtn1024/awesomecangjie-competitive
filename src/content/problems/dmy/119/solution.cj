import std.convert.*
import std.env.*
import std.math.*
import std.sort.*
import std.collection.*

func gcd(a: Int64, b: Int64): Int64 {
    var x = a
    var y = b
    while (y != 0) {
        let t = x % y
        x = y
        y = t
    }
    return x
}

// 若 v 是完全平方数返回其平方根，否则返回 -1
func intSqrtPerfect(v: Int64): Int64 {
    var r = Int64(sqrt(Float64(v)))
    while (r * r > v) { r -= 1 }
    while ((r + 1) * (r + 1) <= v) { r += 1 }
    if (r * r == v) { return r }
    return -1
}

// 枚举差值 d = a - b（d 必为 X 的因子），检查 (d, s) 是否给出合法解
func tryPair(x: Int64, y: Int64, d: Int64, ans: ArrayList<Array<Int64>>): Unit {
    let s = intSqrtPerfect(d * d + 4 * y)
    if (s < 0) { return }
    let a = (s + d) / 2
    let b = (s - d) / 2
    if (b <= 0) { return }
    if (gcd(a, b) != 1) { return }
    let g = x / d
    ans.add([g * a, g * b])
}

func solve(reader: ConsoleReader): Unit {
    let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let x = parts[0]
    let y = parts[1]
    var ans = ArrayList<Array<Int64>>()
    var i: Int64 = 1
    while (i * i <= x) {
        if (x % i == 0) {
            tryPair(x, y, i, ans)
            let j = x / i
            if (j != i) { tryPair(x, y, j, ans) }
        }
        i += 1
    }
    sort(ans, key: { p: Array<Int64> => p[0] })
    println(ans.size)
    for (p in ans) {
        println("${p[0]} ${p[1]}")
    }
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    var i: Int64 = 0
    while (i < t) {
        solve(reader)
        i += 1
    }
}
