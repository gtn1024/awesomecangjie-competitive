import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line1 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line1[0]
    let q = line1[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    // A_i <= 10^6 < 2^20, 需要 20 位 (0..19)
    let B = 20
    // cnt[b][i]: 前缀 i 中第 b 位为 1 的个数
    let cnt = Array<Array<Int64>>(B, { _ => Array<Int64>(n + 1, { _ => 0 }) })
    for (b in 0..B) {
        let mask = Int64(1) << b
        let row = cnt[b]
        for (i in 1..(n + 1)) {
            let add = if ((a[i - 1] & mask) != 0) { 1 } else { 0 }
            row[i] = row[i - 1] + add
        }
    }
    var idx = 0
    while (idx < q) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let l = parts[0]
        let r = parts[1]
        let len = r - l + 1
        var ans = Int64(0)
        for (b in 0..B) {
            let row = cnt[b]
            let x = row[r] - row[l - 1]
            ans += 2 * x * (len - x) * (Int64(1) << b)
        }
        print(ans)
        if (idx < q - 1) {
            print(" ")
        }
        idx++
    }
    println()
}
