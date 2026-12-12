import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let nk = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = nk[0]
    let k = nk[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    var ans: Int64 = -1
    for (s in 0..n) {
        var seen = Array<Bool>(k + 1, { _ => false })
        var ok = true
        for (t in 0..k) {
            let v = a[(s + t) % n]
            if (v < 1 || v > k || seen[v]) {
                ok = false
                break
            }
            seen[v] = true
        }
        if (ok) {
            ans = s + 1
            break
        }
    }
    println(ans)
}
