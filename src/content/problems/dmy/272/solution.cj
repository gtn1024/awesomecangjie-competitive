import std.convert.*
import std.env.*
import std.collection.*

// 并查集：处理「相等」约束
class DSU {
    var fa: Array<Int64>
    init(n: Int64) {
        fa = Array<Int64>(n, { i => i })
    }
    func find(x: Int64): Int64 {
        var r = x
        while (fa[r] != r) {
            r = fa[r]
        }
        var y = x
        while (fa[y] != y) {
            let t = fa[y]
            fa[y] = r
            y = t
        }
        return r
    }
    func union(a: Int64, b: Int64): Unit {
        let ra = find(a)
        let rb = find(b)
        if (ra != rb) {
            fa[ra] = rb
        }
    }
}

func solve(reader: ConsoleReader): Unit {
    let line0 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line0[0]
    let q = line0[1]

    // 前缀点 0..n，共 n+1 个
    let m = n + 1
    let dsu = DSU(m)

    // t=1 不等约束暂存
    var neqL = ArrayList<Int64>()
    var neqR = ArrayList<Int64>()

    var i = Int64(0)
    while (i < q) {
        i += 1
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let l = parts[0]
        let r = parts[1]
        let t = parts[2]
        let a = l - 1  // pre[l-1]
        let b = r      // pre[r]
        if (t == 0) {
            dsu.union(a, b)
        } else {
            neqL.add(a)
            neqR.add(b)
        }
    }

    // 检查 a_i>=1 约束：相邻 pre[i-1] 与 pre[i] 必须不同集合
    var bad = false
    for (j in 1..=n) {
        if (dsu.find(j - 1) == dsu.find(j)) {
            bad = true
        }
    }

    // 检查 t=1 约束：pre[l-1] 与 pre[r] 必须不同集合
    for (k in 0..Int64(neqL.size)) {
        if (dsu.find(neqL[k]) == dsu.find(neqR[k])) {
            bad = true
        }
    }

    if (bad) {
        println("-1")
        return
    }

    // 赋值：pre[i] = find(i)（根下标，集合内相同、集合间不同）
    // a[i] = pre[i] ^ pre[i-1]，因相邻不同集合故 a[i]>=1，且 <=2n<=1e9
    for (j in 1..=n) {
        let preNow = dsu.find(j)
        let prePrev = dsu.find(j - 1)
        let ai = preNow ^ prePrev
        if (j > 1) {
            print(" ")
        }
        print(ai)
    }
    println()
}

main() {
    let reader = getStdIn()
    let T = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..T) {
        solve(reader)
    }
}
