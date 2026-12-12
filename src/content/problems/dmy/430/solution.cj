import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line[0]
    let C = line[1]
    // f[j]: 费用不超过 j 时伤害牌能获得的最大基础伤害和
    // g[j]: 费用不超过 j 时强化牌能获得的最大法术强度和
    let f = Array<Int64>(C + 1, { _ => 0 })
    let g = Array<Int64>(C + 1, { _ => 0 })
    for (_ in 0..n) {
        let card = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let c = card[0]
        let t = card[1]
        let x = card[2]
        var j = C
        if (t == 0) {
            while (j >= c) {
                if (f[j - c] + x > f[j]) {
                    f[j] = f[j - c] + x
                }
                j -= 1
            }
        } else {
            while (j >= c) {
                if (g[j - c] + x > g[j]) {
                    g[j] = g[j - c] + x
                }
                j -= 1
            }
        }
    }
    // 枚举给强化牌分配的费用 i，伤害牌分到 C-i
    var ans: Int64 = 0
    var i: Int64 = 0
    while (i <= C) {
        let v = (g[i] + 1) * f[C - i]
        if (v > ans) {
            ans = v
        }
        i += 1
    }
    println(ans)
}
