import std.convert.*
import std.env.*
import std.sort.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let c = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let d = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    // diff[i] = a_i - b_i；sumB 为所有 b_i 之和
    var sumB: Int64 = 0
    let diff = Array<Int64>(nn, { _ => 0 })
    for (i in 0..nn) {
        sumB += b[i]
        diff[i] = a[i] - b[i]
    }
    // pc[k] = c_0 + ... + c_{k-1}，pd[k] = d_0 + ... + d_{k-1}
    let pc = Array<Int64>(nn + 1, { _ => 0 })
    for (i in 0..nn) {
        pc[i + 1] = pc[i] + c[i]
    }
    let pd = Array<Int64>(nn + 1, { _ => 0 })
    for (i in 0..nn) {
        pd[i + 1] = pd[i] + d[i]
    }
    // diff 升序后 pref[k] = 最小的 k 个 a_i - b_i 之和
    sort(diff)
    let pref = Array<Int64>(nn + 1, { _ => 0 })
    for (i in 0..nn) {
        pref[i + 1] = pref[i] + diff[i]
    }
    // 枚举 apiadu 解题数 k
    var ans: Int64 = pd[nn] + sumB
    for (k in 1..nn + 1) {
        let cur = pc[k] + pd[nn - k] + sumB + pref[k]
        if (cur < ans) {
            ans = cur
        }
    }
    println(ans)
}
