import std.env.*
import std.convert.*

class Solver {
    var n: Int64
    var xs: Array<Int64>
    var ys: Array<Int64>
    var visited: Array<Bool>
    var best: Int64

    init(pxs: Array<Int64>, pys: Array<Int64>) {
        xs = pxs
        ys = pys
        n = Int64(pxs.size) - 1
        visited = Array<Bool>(pxs.size, { _ => false })
        best = 0
    }

    // idx: 当前位置（0..n-1 为白饭，n 为初始位置）
    // dir: 0=U 1=R 2=D 3=L  cnt: 已吃掉的数量
    func dfs(idx: Int64, dir: Int64, cnt: Int64): Unit {
        if (cnt > best) {
            best = cnt
        }
        let cx = xs[idx]
        let cy = ys[idx]
        var ni: Int64 = -1
        var nd: Int64 = 0
        var i: Int64 = 0
        while (i < n) {
            if (!visited[i]) {
                var ok = false
                var dist: Int64 = 0
                if (dir == 0) {
                    if (xs[i] == cx && ys[i] > cy) {
                        ok = true
                        dist = ys[i] - cy
                    }
                } else if (dir == 1) {
                    if (ys[i] == cy && xs[i] > cx) {
                        ok = true
                        dist = xs[i] - cx
                    }
                } else if (dir == 2) {
                    if (xs[i] == cx && ys[i] < cy) {
                        ok = true
                        dist = cy - ys[i]
                    }
                } else {
                    if (ys[i] == cy && xs[i] < cx) {
                        ok = true
                        dist = cx - xs[i]
                    }
                }
                if (ok && (ni < 0 || dist < nd)) {
                    ni = i
                    nd = dist
                }
            }
            i += 1
        }
        if (ni < 0) {
            return
        }
        visited[ni] = true
        dfs(ni, (dir + 3) % 4, cnt + 1)
        dfs(ni, (dir + 1) % 4, cnt + 1)
        visited[ni] = false
    }
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let x0 = Int64.parse(head[0])
    let y0 = Int64.parse(head[1])
    let dr = head[2].toRuneArray()[0]
    var dir: Int64 = 0
    if (dr == r'U') {
        dir = 0
    } else if (dr == r'R') {
        dir = 1
    } else if (dr == r'D') {
        dir = 2
    } else {
        dir = 3
    }

    let xs = Array<Int64>(n + 1, { _ => 0 })
    let ys = Array<Int64>(n + 1, { _ => 0 })
    var i: Int64 = 0
    while (i < n) {
        let q = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        xs[i] = Int64.parse(q[0])
        ys[i] = Int64.parse(q[1])
        i += 1
    }
    xs[n] = x0
    ys[n] = y0

    let s = Solver(xs, ys)
    s.dfs(n, dir, 0)
    println(s.best.toString())
}
