import std.env.*
import std.convert.*

// 统计 n*m <= 2.5e5 网格中「美丽」子矩形个数：
// 四角为空地(1)，内部至少一朵花(2)、至少一棵草(3)。
// 枚举两个边界行，用四个游标 O(m) 扫一遍列：
//   cnt   : 当前行对下已扫过的「角列」(两边界行该列都是空地) 数量，贡献全部角列对数
//   sf/sg : 距离上一个含花/含草列之后的角列数，用于扣除无花/无草的矩形
//   sb    : 距离上一个含花或含草列之后的角列数，加回既无花又无草的矩形（容斥）
main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]
    var g = Array<Int64>(n * m, { _ => 0 })
    var r: Int64 = 0
    while (r < n) {
        let row = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        var c: Int64 = 0
        while (c < m) {
            g[r * m + c] = row[c]
            c += 1
        }
        r += 1
    }
    // 令行数 R 为较小维度，枚举行对更划算（R <= sqrt(2.5e5) ~ 500）
    var R = n
    var C = m
    if (R > C) {
        var g2 = Array<Int64>(R * C, { _ => 0 })
        var i: Int64 = 0
        while (i < R) {
            var j: Int64 = 0
            while (j < C) {
                g2[j * R + i] = g[i * C + j]
                j += 1
            }
            i += 1
        }
        g = g2
        let t = R
        R = C
        C = t
    }
    var ans: Int64 = 0
    var i: Int64 = 0
    while (i < R) {
        let s2 = Array<Int64>(C, { _ => 0 })
        let s3 = Array<Int64>(C, { _ => 0 })
        var c: Int64 = 0
        while (c < C) {
            let v = g[i * C + c]
            if (v == 2) {
                s2[c] = 1
            } else if (v == 3) {
                s3[c] = 1
            }
            c += 1
        }
        var j = i + 1
        while (j < R) {
            c = 0
            while (c < C) {
                let v = g[j * C + c]
                if (v == 2) {
                    s2[c] += 1
                } else if (v == 3) {
                    s3[c] += 1
                }
                c += 1
            }
            var cnt: Int64 = 0
            var sf: Int64 = 0
            var sg: Int64 = 0
            var sb: Int64 = 0
            var tot: Int64 = 0
            var nf: Int64 = 0
            var ng: Int64 = 0
            var nb: Int64 = 0
            c = 0
            while (c < C) {
                if (s2[c] > 0) {
                    sf = 0
                    sb = 0
                }
                if (s3[c] > 0) {
                    sg = 0
                    sb = 0
                }
                if (g[i * C + c] == 1 && g[j * C + c] == 1) {
                    tot += cnt
                    nf += sf
                    ng += sg
                    nb += sb
                    cnt += 1
                    if (s2[c] == 0) {
                        sf += 1
                    }
                    if (s3[c] == 0) {
                        sg += 1
                    }
                    if (s2[c] == 0 && s3[c] == 0) {
                        sb += 1
                    }
                }
                c += 1
            }
            ans += tot - nf - ng + nb
            j += 1
        }
        i += 1
    }
    println(ans)
}
