import std.convert.*
import std.env.*
import std.collection.*

main() {
    let reader = getStdIn()
    let line1 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line1[0]
    let k = line1[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // 数组模拟双向链表（桌面节点）
    var pre = Array<Int64>(n, { _ => -1 })
    var nxt = Array<Int64>(n, { _ => -1 })
    var vval = Array<Int64>(n, { _ => 0 })
    var vidx = Array<Int64>(n, { _ => 0 })
    var head: Int64 = -1
    var tail: Int64 = -1
    var nodeCnt: Int64 = 0

    // 值 -> 桌面节点下标（桌面每个值最多一张）
    var map = HashMap<Int64, Int64>()
    var ans = Array<Int64>(n, { _ => 0 })

    var i: Int64 = 0
    while (i < n) {
        let v = a[i]
        match (map.get(v)) {
            case Some(p) =>
                // 触发器丢弃，ans[i] 保持 0
                var cur = p
                var j: Int64 = 0
                while (j < k && cur != -1) {
                    ans[vidx[cur]] = i + 1
                    map.remove(vval[cur])
                    let nx = nxt[cur]
                    let pr = pre[cur]
                    if (pr != -1) {
                        nxt[pr] = nx
                    }
                    if (nx != -1) {
                        pre[nx] = pr
                    }
                    if (head == cur) {
                        head = nx
                    }
                    if (tail == cur) {
                        tail = pr
                    }
                    cur = nx
                    j += 1
                }
            case None =>
                let nd = nodeCnt
                nodeCnt += 1
                vval[nd] = v
                vidx[nd] = i
                pre[nd] = tail
                nxt[nd] = -1
                if (tail != -1) {
                    nxt[tail] = nd
                } else {
                    head = nd
                }
                tail = nd
                map.add(v, nd)
        }
        i += 1
    }

    var first = true
    for (x in ans) {
        if (first) {
            first = false
        } else {
            print(" ")
        }
        print(x)
    }
    println()
}
