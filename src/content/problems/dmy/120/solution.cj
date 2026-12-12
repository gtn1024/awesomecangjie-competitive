import std.env.*

const SHIFT: Int64 = 1073741824
const MASK: Int64 = 1073741823

// 快速输入：一次性读入字节后逐字符解析
var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0
var glen: Int64 = 0

func nextInt(): Int64 {
    while (gpos < glen) {
        if (Int64(gdata[gpos]) > 32) {
            break
        }
        gpos += 1
    }
    var x: Int64 = 0
    while (gpos < glen) {
        let b = Int64(gdata[gpos])
        if (b <= 32) {
            break
        }
        x = x * 10 + b - 48
        gpos += 1
    }
    return x
}

func readAll(): Array<Byte> {
    let reader = getStdIn()
    return reader.readToEnd().getOrThrow().toArray()
}

// 手写堆排序（Int64 升序）
func siftDown(a: Array<Int64>, ii: Int64, n: Int64): Unit {
    var i = ii
    while (true) {
        let l = 2 * i + 1
        if (l >= n) {
            return
        }
        var mx = l
        let rr = l + 1
        if (rr < n && a[rr] > a[l]) {
            mx = rr
        }
        if (a[mx] <= a[i]) {
            return
        }
        let tmp = a[i]
        a[i] = a[mx]
        a[mx] = tmp
        i = mx
    }
}

func heapSort(a: Array<Int64>, n: Int64): Unit {
    var i = n / 2 - 1
    while (i >= 0) {
        siftDown(a, i, n)
        i -= 1
    }
    var e = n - 1
    while (e > 0) {
        let tmp = a[0]
        a[0] = a[e]
        a[e] = tmp
        siftDown(a, 0, e)
        e -= 1
    }
}

// 数组 Treap：按右端点 r 维护已处理线段
var tkey = Array<Int64>(0, { _ => 0 })
var tpri = Array<Int64>(0, { _ => 0 })
var tL = Array<Int64>(0, { _ => 0 })
var tR = Array<Int64>(0, { _ => 0 })
var thead = Array<Int64>(0, { _ => 0 })
var enext = Array<Int64>(0, { _ => 0 })
var tcnt: Int64 = 0
var seed: Int64 = 88172645463325252

func rnd(): Int64 {
    var x = seed
    x ^= x << 13
    x ^= x >> 7
    x ^= x << 17
    seed = x
    return x
}

func tNewNode(key: Int64): Int64 {
    let idx = tcnt
    tcnt += 1
    tkey[idx] = key
    tpri[idx] = rnd()
    tL[idx] = -1
    tR[idx] = -1
    thead[idx] = -1
    return idx
}

func tInsert(node: Int64, key: Int64, entry: Int64): Int64 {
    if (node == -1) {
        let idx = tNewNode(key)
        thead[idx] = entry
        enext[entry] = -1
        return idx
    }
    if (key == tkey[node]) {
        enext[entry] = thead[node]
        thead[node] = entry
        return node
    } else if (key < tkey[node]) {
        let nl = tInsert(tL[node], key, entry)
        tL[node] = nl
        if (tpri[nl] < tpri[node]) {
            tL[node] = tR[nl]
            tR[nl] = node
            return nl
        }
        return node
    } else {
        let nr = tInsert(tR[node], key, entry)
        tR[node] = nr
        if (tpri[nr] < tpri[node]) {
            tR[node] = tL[nr]
            tL[nr] = node
            return nr
        }
        return node
    }
}

// 并查集
var parent = Array<Int64>(0, { _ => 0 })

func find(x: Int64): Int64 {
    var cur = x
    while (parent[cur] != cur) {
        cur = parent[cur]
    }
    var y = x
    while (parent[y] != cur) {
        let nxt = parent[y]
        parent[y] = cur
        y = nxt
    }
    return cur
}

// 统计/枚举状态
var curId: Int64 = 0
var cnt: Int64 = 0
var limit: Int64 = 0
var bad = false

// 汇报所有 key >= x 的节点里记录的线段（记录为排序后的位置，顶点编号 = 位置 + 1），
// 逐一与当前线段连边并累计边数
func tReport(node: Int64, x: Int64): Unit {
    if (node == -1 || bad) {
        return
    }
    if (tkey[node] < x) {
        tReport(tR[node], x)
        return
    }
    tReport(tL[node], x)
    if (bad) {
        return
    }
    var e = thead[node]
    while (e != -1) {
        cnt += 1
        if (cnt > limit) {
            bad = true
            return
        }
        let ri = find(curId)
        let rj = find(e + 1)
        if (ri != rj) {
            parent[ri] = rj
        }
        e = enext[e]
    }
    tReport(tR[node], x)
}

func solve(): Unit {
    let nn = nextInt()
    let keys = Array<Int64>(nn, { _ => 0 })
    for (i in 0..nn) {
        let l = nextInt()
        let r = nextInt()
        keys[i] = (l << 30) + (SHIFT - r)
    }
    heapSort(keys, nn)

    tkey = Array<Int64>(nn + 2, { _ => 0 })
    tpri = Array<Int64>(nn + 2, { _ => 0 })
    tL = Array<Int64>(nn + 2, { _ => 0 })
    tR = Array<Int64>(nn + 2, { _ => 0 })
    thead = Array<Int64>(nn + 2, { _ => 0 })
    enext = Array<Int64>(nn, { _ => 0 })
    parent = Array<Int64>(nn + 1, { i => i })
    tcnt = 0
    cnt = 0
    limit = nn - 1
    bad = false
    var troot: Int64 = -1
    for (i in 0..nn) {
        if (bad) {
            break
        }
        let r = SHIFT - (keys[i] & MASK)
        curId = i + 1
        tReport(troot, r)
        if (bad) {
            break
        }
        troot = tInsert(troot, r, i)
    }
    if (bad || cnt != limit) {
        println("No")
        return
    }
    var comps: Int64 = 0
    for (i in 1..=nn) {
        if (find(i) == i) {
            comps += 1
        }
    }
    if (comps == 1) {
        println("Yes")
    } else {
        println("No")
    }
}

main() {
    gdata = readAll()
    glen = gdata.size
    let t = nextInt()
    for (_ in 0..t) {
        solve()
    }
}
