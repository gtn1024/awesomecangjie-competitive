import std.convert.*
import std.env.*
import std.collection.*

func mn(a: Int64, b: Int64): Int64 {
    if (a < b) {
        return a
    }
    return b
}

main() {
    let INF: Int64 = 1000000000000000000
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let f = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let cc = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let nn = n
    var i: Int64 = 0
    while (i < nn) {
        f[i] -= 1
        i += 1
    }

    // 入度消除找环
    var inDeg = Array<Int64>(nn, { _ => 0 })
    i = 0
    while (i < nn) {
        inDeg[f[i]] += 1
        i += 1
    }
    var q = ArrayList<Int64>()
    i = 0
    while (i < nn) {
        if (inDeg[i] == 0) {
            q.add(i)
        }
        i += 1
    }
    var qh: Int64 = 0
    while (qh < q.size) {
        let u = q[qh]
        qh += 1
        let p = f[u]
        inDeg[p] -= 1
        if (inDeg[p] == 0) {
            q.add(p)
        }
    }
    var isCyc = Array<Bool>(nn, { _ => false })
    var cycCnt: Int64 = 0
    i = 0
    while (i < nn) {
        if (inDeg[i] > 0) {
            isCyc[i] = true
            cycCnt += 1
        }
        i += 1
    }

    // 反图（树边，排除环上点）CSR
    var off = Array<Int64>(nn + 1, { _ => 0 })
    i = 0
    while (i < nn) {
        if (!isCyc[i]) {
            off[f[i] + 1] += 1
        }
        i += 1
    }
    i = 0
    while (i < nn) {
        off[i + 1] += off[i]
        i += 1
    }
    var childArr = Array<Int64>(nn - cycCnt, { _ => 0 })
    var cur = Array<Int64>(nn, { _ => 0 })
    i = 0
    while (i < nn) {
        cur[i] = off[i]
        i += 1
    }
    i = 0
    while (i < nn) {
        if (!isCyc[i]) {
            childArr[cur[f[i]]] = i
            cur[f[i]] += 1
        }
        i += 1
    }

    var ans = Array<Int64>(nn, { _ => 0 })
    var dep = Array<Int64>(nn, { _ => 0 })
    // 颜色 -> 当前 DFS 路径上该颜色节点的最大深度（-1 表示不存在）
    var treeDep = Array<Int64>(nn + 1, { _ => -1 })
    var prevSave = Array<Int64>(nn, { _ => -1 })

    var done = Array<Bool>(nn, { _ => false })
    var cycList = ArrayList<Int64>()
    var stU = ArrayList<Int64>()
    var stP = ArrayList<Int64>()

    var s: Int64 = 0
    while (s < nn) {
        if (isCyc[s] && !done[s]) {
            cycList.clear()
            var j = s
            while (!done[j]) {
                done[j] = true
                cycList.add(j)
                j = f[j]
            }
            let L = cycList.size

            // 环上每种颜色的出现位置（按环序递增）
            var occ = HashMap<Int64, ArrayList<Int64>>()
            var k: Int64 = 0
            while (k < L) {
                let colv = cc[cycList[k]]
                if (occ.contains(colv)) {
                    occ[colv].add(k)
                } else {
                    var l2 = ArrayList<Int64>()
                    l2.add(k)
                    occ.add(colv, l2)
                }
                k += 1
            }

            // d_i：从 v_{i+1} 出发到第一个颜色同 v_i 的节点的距离
            var d = Array<Int64>(L, { _ => 0 })
            var i2: Int64 = 0
            while (i2 < L) {
                let lst = occ[cc[cycList[i2]]]
                var lo: Int64 = 0
                var hi: Int64 = lst.size
                while (lo < hi) {
                    let mid = (lo + hi) / 2
                    if (lst[mid] > i2) {
                        hi = mid
                    } else {
                        lo = mid + 1
                    }
                }
                if (lo < lst.size) {
                    d[i2] = lst[lo] - i2 - 1
                } else {
                    d[i2] = lst[0] + L - i2 - 1
                }
                i2 += 1
            }

            // ans[v_i] = 1 + min_{k>=0} (k + d_{i+k})，前后缀最小值 O(L)
            var wv = Array<Int64>(L, { _ => 0 })
            i2 = 0
            while (i2 < L) {
                wv[i2] = d[i2] + i2
                i2 += 1
            }
            var suf = Array<Int64>(L, { _ => 0 })
            suf[L - 1] = wv[L - 1]
            var k2: Int64 = L - 2
            while (k2 >= 0) {
                suf[k2] = mn(wv[k2], suf[k2 + 1])
                k2 -= 1
            }
            var pre = Array<Int64>(L, { _ => 0 })
            pre[0] = wv[0]
            i2 = 1
            while (i2 < L) {
                pre[i2] = mn(wv[i2], pre[i2 - 1])
                i2 += 1
            }
            i2 = 0
            while (i2 < L) {
                var best: Int64 = suf[i2] - i2
                if (i2 > 0) {
                    best = mn(best, L + pre[i2 - 1] - i2)
                }
                ans[cycList[i2]] = 1 + best
                i2 += 1
            }

            // 每棵环根树的迭代 DFS
            i2 = 0
            while (i2 < L) {
                let r = cycList[i2]
                stU.clear()
                stP.clear()
                stU.add(r)
                stP.add(off[r])
                dep[r] = 0
                prevSave[r] = treeDep[cc[r]]
                treeDep[cc[r]] = 0
                while (stU.size > 0) {
                    let top = stU.size - 1
                    let u = stU[top]
                    if (stP[top] < off[u + 1]) {
                        let wnode = childArr[stP[top]]
                        stP[top] = stP[top] + 1
                        let colw = cc[wnode]
                        var pos: Int64 = INF
                        if (treeDep[colw] >= 0) {
                            pos = dep[u] - treeDep[colw]
                        }
                        if (occ.contains(colw)) {
                            let lst = occ[colw]
                            var lo2: Int64 = 0
                            var hi2: Int64 = lst.size
                            while (lo2 < hi2) {
                                let mid = (lo2 + hi2) / 2
                                if (lst[mid] >= i2) {
                                    hi2 = mid
                                } else {
                                    lo2 = mid + 1
                                }
                            }
                            var dist: Int64 = 0
                            if (lo2 < lst.size) {
                                dist = lst[lo2] - i2
                            } else {
                                dist = lst[0] + L - i2
                            }
                            pos = mn(pos, dep[u] + dist)
                        }
                        ans[wnode] = 1 + mn(ans[u], pos)
                        dep[wnode] = dep[u] + 1
                        prevSave[wnode] = treeDep[colw]
                        treeDep[colw] = dep[wnode]
                        stU.add(wnode)
                        stP.add(off[wnode])
                    } else {
                        treeDep[cc[u]] = prevSave[u]
                        stU.remove(at: top)
                        stP.remove(at: top)
                    }
                }
                i2 += 1
            }
        }
        s += 1
    }

    var sb = StringBuilder()
    i = 0
    while (i < nn) {
        if (i > 0) {
            sb.append(" ")
        }
        sb.append(ans[i])
        i += 1
    }
    println(sb.toString())
}
