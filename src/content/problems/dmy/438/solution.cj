import std.convert.*
import std.env.*
import std.collection.*
import std.sort.*

// 每个位置 i 的「以 a_i 为最小值的最大区间」[l, r]，及其长度 len
class Seg {
    let l: Int64
    let r: Int64
    let len: Int64
    let v: Int64
    init(l: Int64, r: Int64, len: Int64, v: Int64) {
        this.l = l
        this.r = r
        this.len = len
        this.v = v
    }
}

// 询问：下标 p、长度 k、原始编号 idx
class Query {
    let p: Int64
    let k: Int64
    let idx: Int64
    init(p: Int64, k: Int64, idx: Int64) {
        this.p = p
        this.k = k
        this.idx = idx
    }
}

// 线段树：区间 chmax 更新（不下传），单点查询（沿路径取 max）
func update(tree: Array<Int64>, size: Int64, ql: Int64, qr: Int64, v: Int64): Unit {
    var l = ql + size
    var r = qr + size + 1
    while (l < r) {
        if (l % 2 == 1) {
            if (v > tree[l]) {
                tree[l] = v
            }
            l += 1
        }
        if (r % 2 == 1) {
            r -= 1
            if (v > tree[r]) {
                tree[r] = v
            }
        }
        l = l / 2
        r = r / 2
    }
}

func query(tree: Array<Int64>, size: Int64, pos: Int64): Int64 {
    var p = pos + size
    var res: Int64 = 0
    while (p > 0) {
        if (tree[p] > res) {
            res = tree[p]
        }
        p = p / 2
    }
    return res
}

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ x: String => Int64.parse(x) })
    let n = first[0]
    let q = first[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ x: String => Int64.parse(x) })

    // 单调栈：lb[i] = 左边第一个 < a[i] 的位置 + 1，rb[i] = 右边第一个 <= a[i] 的位置 - 1
    let lb = Array<Int64>(n, { _ => 0 })
    let rb = Array<Int64>(n, { _ => 0 })
    let stk = Array<Int64>(n, { _ => 0 })
    var top: Int64 = 0
    var i: Int64 = 0
    while (i < n) {
        while (top > 0 && a[stk[top - 1]] >= a[i]) {
            top -= 1
        }
        if (top == 0) {
            lb[i] = 0
        } else {
            lb[i] = stk[top - 1] + 1
        }
        stk[top] = i
        top += 1
        i += 1
    }
    top = 0
    i = n - 1
    while (i >= 0) {
        while (top > 0 && a[stk[top - 1]] > a[i]) {
            top -= 1
        }
        if (top == 0) {
            rb[i] = n - 1
        } else {
            rb[i] = stk[top - 1] - 1
        }
        stk[top] = i
        top += 1
        i -= 1
    }

    let segs = ArrayList<Seg>()
    i = 0
    while (i < n) {
        segs.add(Seg(lb[i], rb[i], rb[i] - lb[i] + 1, a[i]))
        i += 1
    }
    sort(segs, key: { s: Seg => s.len }, descending: true)

    let qs = ArrayList<Query>()
    i = 0
    while (i < q) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ x: String => Int64.parse(x) })
        qs.add(Query(line[0] - 1, line[1], i))
        i += 1
    }
    sort(qs, key: { qu: Query => qu.k }, descending: true)

    // 段按 len 降序、询问按 k 降序扫描：加入 len >= k 的段后，点 p 上的最大值即为答案
    var size: Int64 = 1
    while (size < n) {
        size *= 2
    }
    let tree = Array<Int64>(size * 2, { _ => 0 })

    let ans = Array<Int64>(q, { _ => 0 })
    var ptr: Int64 = 0
    for (qu in qs) {
        while (ptr < n && segs[ptr].len >= qu.k) {
            update(tree, size, segs[ptr].l, segs[ptr].r, segs[ptr].v)
            ptr += 1
        }
        ans[qu.idx] = query(tree, size, qu.p)
    }

    i = 0
    while (i < q) {
        println(ans[i])
        i += 1
    }
}
