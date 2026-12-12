import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]
    let c = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let cnt = Array<Int64>(m + 1, { _ => 0 })
    var dup: Int64 = 0
    var ans: Int64 = 0
    if (m == n) {
        for (i in 0..n) {
            let x = c[i]
            cnt[x] += 1
            if (cnt[x] == 2) {
                dup += 1
            }
        }
        if (dup == 0) {
            ans = 1
        }
        println(ans)
    } else {
        for (i in (n - m)..n) {
            let x = c[i]
            cnt[x] += 1
            if (cnt[x] == 2) {
                dup += 1
            }
        }
        for (l in 0..=m) {
            if (dup == 0) {
                ans += 1
            }
            if (l < m) {
                let a = c[l]
                cnt[a] += 1
                if (cnt[a] == 2) {
                    dup += 1
                }
                let b = c[n - m + l]
                cnt[b] -= 1
                if (cnt[b] == 1) {
                    dup -= 1
                }
            }
        }
        println(ans)
    }
}
