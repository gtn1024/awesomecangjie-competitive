import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line1 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line1[0]
    let m = line1[1]
    let nn = n

    // 邻接表 (1-indexed), 用 CSR 式数组节省内存
    var head = Array<Int64>(nn + 2, { _ => -1 })
    var toArr = Array<Int64>(2 * nn, { _ => 0 })
    var nxt = Array<Int64>(2 * nn, { _ => -1 })
    var ecnt = 0
    func addEdge(u: Int64, v: Int64): Unit {
        toArr[ecnt] = v
        nxt[ecnt] = head[u]
        head[u] = Int64(ecnt)
        ecnt++
    }
    var i = 0
    while (i < n - 1) {
        let e = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        addEdge(e[0], e[1])
        addEdge(e[1], e[0])
        i++
    }

    // BFS 建立有根树, parent[1]=0; order 记录 BFS 顺序 (父先于子)
    let parent = Array<Int64>(nn + 1, { _ => 0 })
    let order = Array<Int64>(nn, { _ => 0 })
    var ohead = 0
    var otail = 0
    order[otail] = 1
    otail++
    parent[1] = 0
    while (ohead < otail) {
        let u = order[ohead]
        ohead++
        var e = head[u]
        while (e != -1) {
            let v = toArr[e]
            if (v != parent[u]) {
                parent[v] = u
                order[otail] = v
                otail++
            }
            e = nxt[e]
        }
    }

    // f[x][i], i in 0..50, 共 51 列. 扁平存储: f[x*W + i]
    // 用 Int32 减小内存 (5e5 * 51 * 4 ≈ 102MB)
    let W = 51
    let stride = Int64(W)
    let f = Array<Int32>((nn + 1) * W, { _ => 0 })

    // 处理每个炸弹: 沿父链向上走, 用差分抵消子树内重复部分
    var bi = 0
    while (bi < m) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let p = parts[0]
        let w = parts[1]
        var cur = p
        var rem = w
        var bc = Int64(cur) * stride + rem
        f[bc] = f[bc] + 1
        while (rem > 0) {
            let child = cur
            cur = parent[cur]
            rem -= 1
            if (cur == 0) {
                break
            }
            if (rem > 0) {
                let baseCur = Int64(cur) * stride
                let baseChild = Int64(child) * stride
                let p1 = baseCur + rem
                f[p1] = f[p1] + 1
                let p2 = baseChild + rem - 1
                f[p2] = f[p2] - 1
            } else {
                let baseCur = Int64(cur) * stride
                f[baseCur] = f[baseCur] + 1
                break
            }
        }
        bi++
    }

    // 自顶向下传播: f[x][i] += f[parent][i+1], i in 0..49
    // order 是 BFS 顺序, 顺序遍历即父先于子
    var oi = 1  // 跳过根 1
    while (oi < nn) {
        let x = order[oi]
        let par = parent[x]
        var offX = Int64(x) * stride
        var offP = Int64(par) * stride
        var ii = 0
        while (ii < 50) {
            f[offX] = f[offX] + f[offP + 1]
            offX += 1
            offP += 1
            ii++
        }
        oi++
    }

    // ans[x] = sum_i f[x][i]
    var xi = 1
    while (xi <= nn) {
        var s = Int64(0)
        var off = Int64(xi) * stride
        var ii = 0
        while (ii < W) {
            s += Int64(f[off])
            off += 1
            ii++
        }
        if (xi > 1) {
            print(" ")
        }
        print(s)
        xi++
    }
    println()
}
