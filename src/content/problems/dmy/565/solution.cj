import std.env.*
import std.convert.*
import std.sort.*

func diff(x: Int64, y: Int64): Int64 {
    if (x > y) {
        x - y
    } else {
        y - x
    }
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let kids = Array<(Int64, Int64)>(n, { i => (a[i], i + 1) })
    sort(kids, key: { k => k[0] }, descending: true)
    let w = n + 2
    let dp = Array<Int64>(w * w, { _ => 0 })
    let last = kids[n - 1]
    for (l in 1..=n) {
        dp[l * w + l] = last[0] * diff(last[1], l)
    }
    for (len in 2..=n) {
        let kid = kids[n - len]
        let v = kid[0]
        let p = kid[1]
        for (l in 1..=(n - len + 1)) {
            let r = l + len - 1
            let fromLeft = dp[(l + 1) * w + r] + v * diff(p, l)
            let fromRight = dp[l * w + r - 1] + v * diff(p, r)
            dp[l * w + r] = if (fromLeft > fromRight) { fromLeft } else { fromRight }
        }
    }
    println(dp[w + n])
}
