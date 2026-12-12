import std.env.*
import std.convert.*
import std.collection.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())

    // 前向星存边，边权为字母对应的二进制位
    let mm = 2 * (n - 1)
    let head = Array<Int64>(n + 1, { _ => -1 })
    let to = Array<Int64>(mm, { _ => 0 })
    let bit = Array<Int64>(mm, { _ => 0 })
    let nxt = Array<Int64>(mm, { _ => 0 })
    var ec: Int64 = 0
    for (_ in 0..(n - 1)) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let u = Int64.parse(line[0])
        let v = Int64.parse(line[1])
        let rs = line[2].toRuneArray()
        let shift = Int64(UInt32(rs[0]) - UInt32(r'a'))
        let b = Int64(1) << shift
        to[ec] = v
        bit[ec] = b
        nxt[ec] = head[u]
        head[u] = ec
        ec += 1
        to[ec] = u
        bit[ec] = b
        nxt[ec] = head[v]
        head[v] = ec
        ec += 1
    }

    // 迭代 DFS：mask[x] 为根到 x 路径上各字母奇偶性的异或掩码
    let mask = Array<Int64>(n + 1, { _ => 0 })
    let seen = Array<Bool>(n + 1, { _ => false })
    let stack = Array<Int64>(n + 1, { _ => 0 })
    var top: Int64 = 0
    stack[top] = 1
    top += 1
    seen[1] = true
    while (top > 0) {
        top -= 1
        let u = stack[top]
        var e = head[u]
        while (e != -1) {
            let v = to[e]
            if (!seen[v]) {
                seen[v] = true
                mask[v] = mask[u] ^ bit[e]
                stack[top] = v
                top += 1
            }
            e = nxt[e]
        }
    }

    // 统计每种掩码的出现次数
    let cnt = HashMap<Int64, Int64>()
    for (u in 1..=n) {
        let m = mask[u]
        if (cnt.contains(m)) {
            cnt[m] = cnt[m] + 1
        } else {
            cnt[m] = 1
        }
    }

    // 路径 (u, v) 好当且仅当 popcount(mask[u] ^ mask[v]) <= 1，
    // 即 mask[v] 属于 {mask[u]} ∪ {mask[u] ^ 2^c}，最后去掉 v == u 自身
    for (u in 1..=n) {
        let m = mask[u]
        var res: Int64 = 0
        if (cnt.contains(m)) {
            res += cnt[m]
        }
        for (c in 0..26) {
            let t = m ^ (Int64(1) << c)
            if (cnt.contains(t)) {
                res += cnt[t]
            }
        }
        res -= 1
        if (u > 1) {
            print(' ')
        }
        print(res)
    }
    println()
}
