import std.convert.*
import std.console.*

main() {
    let reader = Console.stdIn
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n

    // 读取 LCA 矩阵，L[i][j] 为节点 (i+1) 与 (j+1) 的 LCA 编号（1..n）
    let L = Array<Array<Int64>>(nn, { _ =>
        reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    })

    // depth[u] = u 的真祖先是 u 的祖先的节点数（含自身）减 1
    // w 是 u 的祖先当且仅当 L[w][u] == w+1
    var depth = Array<Int64>(nn, { _ => 0 })
    for (u in 0 .. nn) {
        var cnt = 0
        for (w in 0 .. nn) {
            if (L[w][u] == w + 1) {
                cnt += 1
            }
        }
        depth[u] = Int64(cnt) - 1
    }

    // 父亲 = u 的祖先中深度恰好为 depth[u]-1 的那个
    var parent = Array<Int64>(nn, { _ => -1 })
    for (u in 0 .. nn) {
        if (depth[u] == 0) {
            parent[u] = -1
            continue
        }
        let targetDepth = depth[u] - 1
        for (w in 0 .. nn) {
            if (L[w][u] == w + 1 && depth[w] == targetDepth) {
                parent[u] = w + 1
                break
            }
        }
    }

    for (i in 0 .. nn) {
        if (i > 0) {
            print(" ")
        }
        print(parent[i])
    }
    println()
}
