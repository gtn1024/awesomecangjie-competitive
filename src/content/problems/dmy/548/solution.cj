import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    let INF: Int64 = 4000000000000000000
    for (_ in 0..t) {
        let head = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let n = head[0]
        let m = head[1]
        let x = head[2]
        let y = head[3]
        let z = head[4]
        let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let nn = n
        let prev = Array<Int64>(nn + 1, { _ => 0 })
        let cur = Array<Int64>(nn + 1, { _ => 0 })
        let A = Array<Int64>(nn + 1, { _ => INF })
        for (j in 0..=nn) {
            prev[j] = x + j * z
        }
        for (i in 1..=m) {
            let bi = b[i - 1]
            A[0] = INF
            for (j in 1..=nn) {
                let diff = a[j - 1] - bi
                let av = if (diff >= 0) { diff } else { -diff }
                let matched = prev[j - 1] + y * av
                let deleted = A[j - 1] + z
                A[j] = if (matched < deleted) { matched } else { deleted }
            }
            var best: Int64 = INF
            for (j in 1..=nn) {
                let cand = A[j] + (nn - j) * z
                if (cand < best) {
                    best = cand
                }
            }
            let start = x + best
            cur[0] = start
            for (j in 1..=nn) {
                let viaDelete = start + j * z
                cur[j] = if (A[j] < viaDelete) { A[j] } else { viaDelete }
            }
            for (j in 0..=nn) {
                prev[j] = cur[j]
            }
        }
        var ans: Int64 = INF
        for (j in 0..=nn) {
            let cand = prev[j] + (nn - j) * z
            if (cand < ans) {
                ans = cand
            }
        }
        println(ans)
    }
}
