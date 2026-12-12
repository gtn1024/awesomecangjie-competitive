import std.env.*
import std.convert.*

// 线段树维护：标签区间 [l, r] 合法（pos[l] < pos[l+1] < ... < pos[r]）当且仅当
// 相邻边 b[k] = [pos[k] < pos[k+1]] 全为 1。维护每个节点的：
// len/sum（区间长度与权值和）、preLen/preSum（最长前缀合法段）、
// sufLen/sufSum（最长后缀合法段）、mx（区间内合法段权值和最大值）、
// edge（区间最右端叶子的 b 值，供父节点合并判断跨区间连通性）。
class SegTree {
    var sz: Int64
    var len: Array<Int64>
    var sum: Array<Int64>
    var preLen: Array<Int64>
    var preSum: Array<Int64>
    var sufLen: Array<Int64>
    var sufSum: Array<Int64>
    var mx: Array<Int64>
    var edge: Array<Int64>

    init(n: Int64) {
        var N = 1
        while (N < n) {
            N = N * 2
        }
        sz = N
        let size = N * 2
        len = Array<Int64>(size, { _ => 0 })
        sum = Array<Int64>(size, { _ => 0 })
        preLen = Array<Int64>(size, { _ => 0 })
        preSum = Array<Int64>(size, { _ => 0 })
        sufLen = Array<Int64>(size, { _ => 0 })
        sufSum = Array<Int64>(size, { _ => 0 })
        mx = Array<Int64>(size, { _ => 0 })
        edge = Array<Int64>(size, { _ => 0 })
    }

    func pull(p: Int64): Unit {
        let l = p * 2
        let r = p * 2 + 1
        let lLen = len[l]
        let rLen = len[r]
        len[p] = lLen + rLen
        sum[p] = sum[l] + sum[r]
        edge[p] = edge[r]
        if (preLen[l] == lLen) {
            if (edge[l] == 1) {
                preLen[p] = lLen + preLen[r]
                preSum[p] = sum[l] + preSum[r]
            } else {
                preLen[p] = lLen
                preSum[p] = sum[l]
            }
        } else {
            preLen[p] = preLen[l]
            preSum[p] = preSum[l]
        }
        if (sufLen[r] == rLen) {
            if (edge[l] == 1) {
                sufLen[p] = sufLen[l] + rLen
                sufSum[p] = sufSum[l] + sum[r]
            } else {
                sufLen[p] = rLen
                sufSum[p] = sum[r]
            }
        } else {
            sufLen[p] = sufLen[r]
            sufSum[p] = sufSum[r]
        }
        var m = mx[l]
        if (mx[r] > m) {
            m = mx[r]
        }
        if (edge[l] == 1) {
            let c = sufSum[l] + preSum[r]
            if (c > m) {
                m = c
            }
        }
        mx[p] = m
    }

    func setLeaf(k: Int64, w: Int64, e: Int64): Unit {
        let p = sz + k - 1
        len[p] = 1
        sum[p] = w
        preLen[p] = 1
        preSum[p] = w
        sufLen[p] = 1
        sufSum[p] = w
        mx[p] = w
        edge[p] = e
    }

    func climb(p0: Int64): Unit {
        var p = p0 / 2
        while (p >= 1) {
            pull(p)
            p = p / 2
        }
    }

    func updateWeight(i: Int64, v: Int64): Unit {
        let p = sz + i - 1
        sum[p] = v
        preSum[p] = v
        sufSum[p] = v
        mx[p] = v
        climb(p)
    }

    func updateEdge(k: Int64, b: Int64): Unit {
        let p = sz + k - 1
        edge[p] = b
        climb(p)
    }
}

func fixEdge(st: SegTree, pos: Array<Int64>, n: Int64, k: Int64): Unit {
    if (k < 1 || k >= n) {
        return
    }
    var b: Int64 = 0
    if (pos[k] < pos[k + 1]) {
        b = 1
    }
    st.updateEdge(k, b)
}

main() {
    let reader = getStdIn()
    let line0 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ s: String => Int64.parse(s) })
    let n = line0[0]
    let q = line0[1]
    let P = Array<Int64>(n + 1, { _ => 0 })
    let pos = Array<Int64>(n + 1, { _ => 0 })
    let pLine = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ s: String => Int64.parse(s) })
    for (i in 0..n) {
        P[i + 1] = pLine[i]
        pos[pLine[i]] = i + 1
    }
    let st = SegTree(n)
    let wLine = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ s: String => Int64.parse(s) })
    for (i in 1..=n) {
        var e: Int64 = 0
        if (i < n && pos[i] < pos[i + 1]) {
            e = 1
        }
        st.setLeaf(i, wLine[i - 1], e)
    }
    var p = st.sz - 1
    while (p >= 1) {
        st.pull(p)
        p = p - 1
    }
    println(st.sum[1] - st.mx[1])
    for (qi in 1..=q) {
        let op = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ s: String => Int64.parse(s) })
        if (op[0] == 1) {
            let x = op[1]
            let y = op[2]
            let i = P[x]
            let j = P[y]
            P[x] = j
            P[y] = i
            pos[i] = y
            pos[j] = x
            fixEdge(st, pos, n, i - 1)
            fixEdge(st, pos, n, i)
            fixEdge(st, pos, n, j - 1)
            fixEdge(st, pos, n, j)
        } else {
            st.updateWeight(op[1], op[2])
        }
        println(st.sum[1] - st.mx[1])
    }
}
