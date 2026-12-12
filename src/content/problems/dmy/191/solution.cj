import std.convert.*
import std.env.*

const MOD: Int64 = 998244353

// G(a, b) = sum_{i < a, j < b} f[i xor j]，模 MOD。
// 用二叉 trie（完全二叉树，堆式存储）上的按位递归计算，每层 O(1)。
func g(a0: Int64, b0: Int64, n: Int64, tot: Array<Int64>): Int64 {
    if (a0 == 0 || b0 == 0) {
        return 0
    }
    var a = a0
    var b = b0
    var node: Int64 = 1
    var ans: Int64 = 0
    var level = n
    while (level > 0) {
        let half: Int64 = 1 << (level - 1)
        let aHi = a > half
        let bHi = b > half
        if (aHi && bHi) {
            let totL = tot[node * 2]
            let totR = tot[node * 2 + 1]
            ans = (ans + half * totL) % MOD
            let bh = (b - half) % MOD
            let ah = (a - half) % MOD
            ans = (ans + bh * totR) % MOD
            ans = (ans + ah * totR) % MOD
            a = a - half
            b = b - half
            node = node * 2
        } else if (aHi) {
            let totL = tot[node * 2]
            ans = (ans + (b % MOD) * totL) % MOD
            a = a - half
            node = node * 2 + 1
        } else if (bHi) {
            let totL = tot[node * 2]
            ans = (ans + (a % MOD) * totL) % MOD
            b = b - half
            node = node * 2 + 1
        } else {
            node = node * 2
        }
        level = level - 1
    }
    ans = (ans + tot[node]) % MOD
    return ans
}

main() {
    let reader = getStdIn()
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = head[0]
    let Q = head[1]
    let size: Int64 = 1 << n
    let tot = Array<Int64>(2 * size, { _ => 0 })
    let fv = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    for (i in 0..size) {
        tot[size + i] = fv[i] % MOD
    }
    var k = size - 1
    while (k >= 1) {
        tot[k] = (tot[k * 2] + tot[k * 2 + 1]) % MOD
        k = k - 1
    }
    for (_ in 0..Q) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        if (parts[0] == "1") {
            let i = Int64.parse(parts[1])
            let v = Int64.parse(parts[2]) % MOD
            var node = size + i
            while (node >= 1) {
                tot[node] = (tot[node] + v) % MOD
                node = node / 2
            }
        } else {
            let x1 = Int64.parse(parts[1])
            let y1 = Int64.parse(parts[2])
            let x2 = Int64.parse(parts[3])
            let y2 = Int64.parse(parts[4])
            var r = (g(x2 + 1, y2 + 1, n, tot) - g(x1, y2 + 1, n, tot) - g(x2 + 1, y1, n, tot) + g(x1, y1, n, tot)) % MOD
            if (r < 0) {
                r = r + MOD
            }
            println(r)
        }
    }
}
