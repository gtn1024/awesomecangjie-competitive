import std.env.*
import std.convert.*
import std.sort.*

// 树状数组（Fenwick），基于值域 [1..n]，0 基内部下标
// add(x, v)：把下标 x（1 基外部）处累加 v
// sum(x)：前 x 个之和（外部下标 1..x）
var tree: Array<Int64> = Array<Int64>(1, { _ => 0 })
var treeN: Int64 = 0

func treeAdd(x0: Int64, v: Int64): Unit {
    var x = x0
    while (x <= treeN) {
        tree[x] += v
        x += x & (-x)
    }
}

func treeSum(x0: Int64): Int64 {
    var s: Int64 = 0
    var x = x0
    while (x > 0) {
        s += tree[x]
        x -= x & (-x)
    }
    return s
}

main() {
    let reader = getStdIn()
    let line0 = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(line0[0])
    let m = Int64.parse(line0[1])

    let a = Array<Int64>(n + 1, { _ => 0 })
    let row = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    var i = 1
    while (i <= n) {
        a[i] = Int64.parse(row[i - 1])
        i += 1
    }

    treeN = n
    tree = Array<Int64>(n + 2, { _ => 0 })

    // 全局逆序对 inverse
    var inverse: Int64 = 0
    i = n
    while (i >= 1) {
        // a[i] 前面（值 <= a[i]-1）右侧已插入的个数：treeSum(a[i] - 1)
        // 但参考代码用 treeSum(a[i])（值 < a[i]，因排列无相等）统计右侧比它小的
        inverse += treeSum(a[i] - 1)
        treeAdd(a[i], 1)
        i -= 1
    }
    // 清空树状数组
    i = 1
    while (i <= n) {
        tree[i] = 0
        i += 1
    }

    // 莫队块大小 = ceil(sqrt(n))
    var BS: Int64 = 1
    var lo = 1
    var hi = n + 1
    while (lo < hi) {
        let mid = (lo + hi) / 2
        if (mid * mid < n) {
            lo = mid + 1
        } else {
            hi = mid
        }
    }
    BS = lo
    if (BS < 1) { BS = 1 }

    // 收集查询（每个原始询问拆 4 段）
    let cap4 = m * 4
    let ql = Array<Int64>(cap4, { _ => 0 })
    let qr = Array<Int64>(cap4, { _ => 0 })
    let qid = Array<Int64>(cap4, { _ => 0 })
    let qsgn = Array<Int64>(cap4, { _ => 0 })
    var nq: Int64 = 0
    let inverse0 = inverse
    let ans = Array<Int64>(m, { _ => inverse0 })

    i = 0
    while (i < m) {
        let qln = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let l1 = Int64.parse(qln[0])
        let r1 = Int64.parse(qln[1])
        let l2 = Int64.parse(qln[2])
        let r2 = Int64.parse(qln[3])
        // [l1,r2] sgn=-1
        ql[nq] = l1; qr[nq] = r2; qid[nq] = i; qsgn[nq] = -1; nq += 1
        // [l1,r1] sgn=+1
        ql[nq] = l1; qr[nq] = r1; qid[nq] = i; qsgn[nq] = 1; nq += 1
        // [l2,r2] sgn=+1
        ql[nq] = l2; qr[nq] = r2; qid[nq] = i; qsgn[nq] = 1; nq += 1
        // [r1+1,l2-1] sgn=+1（若非空）
        if (r1 + 1 <= l2 - 1) {
            ql[nq] = r1 + 1; qr[nq] = l2 - 1; qid[nq] = i; qsgn[nq] = 1; nq += 1
        }
        i += 1
    }

    // 对查询排序：按 l/BS 分块，块内按 r 升序
    let order = Array<Int64>(nq, { k: Int64 => k })
    let nqq = nq
    let nBS = BS
    sort(order, lessThan: { p: Int64, q2: Int64 =>
        let bp = ql[p] / nBS
        let bq = ql[q2] / nBS
        if (bp != bq) {
            bp < bq
        } else {
            qr[p] < qr[q2]
        }
    })

    // 莫队移动指针
    var sum: Int64 = 0
    var sz: Int64 = 0
    var l: Int64 = 1
    var r: Int64 = 0
    var idx = 0
    while (idx < nqq) {
        let q = order[idx]
        let qlv = ql[q]
        let qrv = qr[q]
        // 右扩
        while (r < qrv) {
            r += 1
            // 新元素 a[r] 在最右，与当前窗口形成的逆序对 = 窗口中值 > a[r] 的个数
            sum += sz - treeSum(a[r])
            treeAdd(a[r], 1)
            sz += 1
        }
        // 左扩
        while (l > qlv) {
            l -= 1
            sum += treeSum(a[l] - 1)
            treeAdd(a[l], 1)
            sz += 1
        }
        // 右缩
        while (r > qrv) {
            treeAdd(a[r], -1)
            sz -= 1
            sum -= sz - treeSum(a[r])
            r -= 1
        }
        // 左缩
        while (l < qlv) {
            treeAdd(a[l], -1)
            sz -= 1
            sum -= treeSum(a[l] - 1)
            l += 1
        }
        let pairs = (r - l + 1) * (r - l) / 2
        let other = pairs - sum
        ans[qid[q]] += qsgn[q] * (sum - other)
        idx += 1
    }

    i = 0
    while (i < m) {
        println(ans[i])
        i += 1
    }
}
