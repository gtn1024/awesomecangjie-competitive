import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = head[0]
    let m = head[1]
    let g = Array<Array<Int64>>(n, { _ =>
        reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    })

    var best: Int64 = -1
    // 枚举 2x2 方块的左上角 (r, c)，missing 表示不放的那个角
    for (r in 0..n - 1) {
        for (c in 0..m - 1) {
            // 四个角：0=左上 1=右上 2=左下 3=右下
            var s = Array<Int64>(4, { _ => 0 })
            s[0] = g[r][c]
            s[1] = g[r][c + 1]
            s[2] = g[r + 1][c]
            s[3] = g[r + 1][c + 1]
            for (missing in 0..4) {
                var ok = true
                var sum: Int64 = 0
                for (k in 0..4) {
                    if (k == missing) {
                        continue
                    }
                    if (s[k] == -1) {
                        ok = false
                        break
                    }
                    sum += s[k]
                }
                if (ok && sum > best) {
                    best = sum
                }
            }
        }
    }
    println(best)
}
