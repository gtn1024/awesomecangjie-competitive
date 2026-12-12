import std.env.*
import std.convert.*

main(): Int64 {
    let reader = getStdIn()
    let n = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })[0]
    if (n == 1) {
        println("YES")
        println("A")
        return 0
    }
    if (n % 2 == 1) {
        println("NO")
        return 0
    }
    if (n == 2) {
        println("YES")
        println("BA")
        return 0
    }
    let m = n / 2
    let e = 2 * m
    // 城市 i 与 i+m 配成一对，转移只依赖对编号 u = i mod m：
    // 走 A 到城市 2u，走 B 到城市 2u+1，下一跳对编号为 (2u+d) mod m。
    // 在顶点 0..m-1、出边 u -> (2u+d) mod m (d=0,1) 的有向图 D 上求欧拉回路
    // （每个顶点入度=出度=2，Hierholzer 迭代版）。
    let ptr = Array<Int64>(m, { _ => 0 })
    let stack = Array<Int64>(e + 2, { _ => 0 })
    let circ = Array<Int64>(e + 2, { _ => 0 })
    var sp: Int64 = 1
    var cnt: Int64 = 0
    stack[0] = 0
    while (sp > 0) {
        let u = stack[sp - 1]
        if (ptr[u] < 2) {
            let d = ptr[u]
            ptr[u] = d + 1
            stack[sp] = (2 * u + d) % m
            sp = sp + 1
        } else {
            sp = sp - 1
            circ[cnt] = u
            cnt = cnt + 1
        }
    }
    // circ 是逆序顶点序列，正序为 f(k) = circ[cnt-1-k]。
    // 回路必须由自环 0->0（走 A）闭合，旋转欧拉回路使该边成为最后一条边。
    var j: Int64 = -1
    for (k in 0..e) {
        if (circ[cnt - 1 - k] == 0 && circ[cnt - 2 - k] == 0) {
            j = k
            break
        }
    }
    // 沿回路顺序填每个城市的传送门：边 (u -> (2u+d) mod m) 对应的城市值为 2u+d，
    // 城市 2u+d 走传送门 d，且每个城市值恰好对应一条边。
    let s = Array<UInt8>(n, { _ => UInt8(65) })
    var v: Int64 = 0
    for (k in 0..e) {
        let idx = (j + 1 + k) % e
        let u = circ[cnt - 1 - idx]
        let un = circ[cnt - 2 - idx]
        let d = if (un == (2 * u + 1) % m) { 1 } else { 0 }
        s[v] = if (d == 0) { UInt8(65) } else { UInt8(66) }
        v = 2 * u + d
    }
    println("YES")
    println(String.fromUtf8(s))
    return 0
}
