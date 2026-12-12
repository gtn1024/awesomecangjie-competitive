import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line0 = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(line0[0])
    let m = Int64.parse(line0[1])
    let q = Int64.parse(line0[2])

    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let c = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let nn = n
    let N = 1 << nn
    let INF = Int64(4000000000000000000)

    // 第 1 层：降落在机场 a[i]，车上 1 头大象，费用为机票 c[i]
    var dcur = Array<Int64>(N, { _ => INF })
    var i: Int64 = 0
    while (i < m) {
        dcur[a[i]] = c[i]
        i += 1
    }

    // best[v] = 到 v 的最小总费用（机票 + 路费 + 油费）
    let dc0 = dcur
    var best = Array<Int64>(N, { idx => dc0[idx] })

    let bits = Array<Int64>(nn, { x => 1 << x })
    let w = Array<Int64>(nn, { _ => 0 })

    // 分层 DP：dcur 为第 j 层（车上有 j 头大象，已走 j-1 条边）
    // 转移：dnext[v'] = min over x of dcur[v' ^ (1<<x)] + (j + b[x])
    var j: Int64 = 1
    while (j <= nn) {
        var x: Int64 = 0
        while (x < nn) {
            w[x] = j + b[x]
            x += 1
        }
        let dnext = Array<Int64>(N, { _ => INF })
        x = 0
        while (x < nn) {
            let bit = bits[x]
            let wx = w[x]
            var v: Int64 = 0
            while (v < N) {
                let cand = dcur[v ^ bit] + wx
                if (cand < dnext[v]) {
                    dnext[v] = cand
                }
                v += 1
            }
            x += 1
        }
        var v: Int64 = 0
        while (v < N) {
            if (dnext[v] < best[v]) {
                best[v] = dnext[v]
            }
            v += 1
        }
        dcur = dnext
        j += 1
    }

    var k: Int64 = 0
    while (k < q) {
        let f = Int64.parse(reader.readln().getOrThrow())
        println(best[f])
        k += 1
    }
}
