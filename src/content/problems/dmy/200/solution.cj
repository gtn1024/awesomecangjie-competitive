import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let nq = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nq[0]
    let q = nq[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    // d_i = a_i - b_i, prefix sum p_i = sum_{j<=i} d_j
    // answer = sum_{i=1}^{n-1} |p_i|, requires p_n == 0
    let p = Array<Int64>(n, { _ => Int64(0) })
    var s = Int64(0)
    for (i in 0..n) {
        s += a[i] - b[i]
        p[i] = s
    }
    let possible = (p[n - 1] == Int64(0))
    var sumAbs = Int64(0)
    for (i in 0..n - 1) {
        sumAbs += if (p[i] >= Int64(0)) { p[i] } else { -p[i] }
    }
    for (_ in 0..q) {
        let qline = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ x: String => Int64.parse(x) })
        let typ = qline[0]
        let i = qline[1]  // 1-based, 1 <= i < n
        let k = qline[2]
        let idx = i - 1  // 0-based index into p
        let oldAbs = if (p[idx] >= Int64(0)) { p[idx] } else { -p[idx] }
        sumAbs -= oldAbs
        if (typ == Int64(1)) {
            // type1: A_i -= k, A_{i+1} += k => d_i -= k, d_{i+1} += k => p_i -= k
            p[idx] -= k
        } else {
            // type2: A_i += k, A_{i+1} -= k => d_i += k, d_{i+1} -= k => p_i += k
            p[idx] += k
        }
        let newAbs = if (p[idx] >= Int64(0)) { p[idx] } else { -p[idx] }
        sumAbs += newAbs
        if (possible) {
            println(sumAbs)
        } else {
            println(-1)
        }
    }
}
