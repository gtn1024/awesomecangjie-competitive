import std.convert.*
import std.env.*

const MAXBIT: Int64 = 30

func popcount(x: Int64): Int64 {
    var v = x
    var c: Int64 = 0
    while (v > 0) {
        c += v & 1
        v >>= 1
    }
    c
}

func trieInsert(ch0: Array<Int64>, ch1: Array<Int64>, cnt: Array<Int64>, nodeCnt: Int64, v: Int64): Int64 {
    var nc = nodeCnt
    var node: Int64 = 1
    var b: Int64 = MAXBIT - 1
    while (b >= 0) {
        let bit = (v >> b) & 1
        var nxt: Int64 = 0
        if (bit == 0) {
            nxt = ch0[node]
        } else {
            nxt = ch1[node]
        }
        if (nxt == 0) {
            nxt = nc + 1
            if (bit == 0) {
                ch0[node] = nxt
            } else {
                ch1[node] = nxt
            }
            nc += 1
        }
        node = nxt
        cnt[node] += 1
        b -= 1
    }
    nc
}

func trieQuery(ch0: Array<Int64>, ch1: Array<Int64>, cnt: Array<Int64>, v: Int64, x: Int64): Int64 {
    var node: Int64 = 1
    var res: Int64 = 0
    var b: Int64 = MAXBIT - 1
    while (b >= 0) {
        let vb = (v >> b) & 1
        let xb = (x >> b) & 1
        if (xb == 0) {
            if (vb == 0) {
                res += cnt[ch1[node]]
            } else {
                res += cnt[ch0[node]]
            }
        }
        if (vb == xb) {
            node = ch0[node]
        } else {
            node = ch1[node]
        }
        if (node == 0) {
            break
        }
        b -= 1
    }
    res
}

main() {
    let reader = getStdIn()
    let l1 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = l1[0]
    let x = l1[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let pcArr = Array<Int64>(n, { i => popcount(a[i]) })
    let cntPc = Array<Int64>(31, { _ => 0 })
    for (p in pcArr) {
        cntPc[p] += 1
    }
    let ch0 = Array<Array<Int64>>(31, { p => Array<Int64>(cntPc[p] * 30 + 16, { _ => 0 }) })
    let ch1 = Array<Array<Int64>>(31, { p => Array<Int64>(cntPc[p] * 30 + 16, { _ => 0 }) })
    let cnt = Array<Array<Int64>>(31, { p => Array<Int64>(cntPc[p] * 30 + 16, { _ => 0 }) })
    let nodeCnt = Array<Int64>(31, { _ => 1 })
    let ans = Array<Int64>(n, { _ => 0 })
    var i = n - 1
    while (i >= 0) {
        let v = a[i]
        let pi = pcArr[i]
        var p2 = pi
        while (p2 < 31) {
            if (cntPc[p2] > 0) {
                ans[i] += trieQuery(ch0[p2], ch1[p2], cnt[p2], v, x)
            }
            p2 += 1
        }
        nodeCnt[pi] = trieInsert(ch0[pi], ch1[pi], cnt[pi], nodeCnt[pi], v)
        i -= 1
    }
    for (i in 0..n) {
        print(ans[i])
        if (i < n - 1) {
            print(" ")
        }
    }
    println()
}
