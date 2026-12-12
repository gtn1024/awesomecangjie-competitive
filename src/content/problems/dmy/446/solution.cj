import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]

    // r[i] 为在第 i 行游动的小鱼数量，c[i] 为在第 i 列游动的小鱼数量
    let r = Array<Int64>(n + 1, { _ => 0 })
    let c = Array<Int64>(n + 1, { _ => 0 })
    for (_ in 0..m) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let op = Int64.parse(line[0])
        let k = Int64.parse(line[1])
        if (op == 1) {
            r[k] += 1
        } else {
            c[k] += 1
        }
    }

    // R(x) = r[x] + r[x+1] + r[x+2] 只由 x 决定，从小到大枚举，只在严格变大时更新，
    // 这样并列最优时保留最小的 x
    var bestR: Int64 = -1
    var bestX: Int64 = 0
    for (x in 1..=n - 2) {
        let cur = r[x] + r[x + 1] + r[x + 2]
        if (cur > bestR) {
            bestR = cur
            bestX = x
        }
    }

    // C(y) = c[y] + c[y+1] + c[y+2] 同理，取最小的 y
    var bestC: Int64 = -1
    var bestY: Int64 = 0
    for (y in 1..=n - 2) {
        let cur = c[y] + c[y + 1] + c[y + 2]
        if (cur > bestC) {
            bestC = cur
            bestY = y
        }
    }

    println(bestX.toString() + " " + bestY.toString())
}
