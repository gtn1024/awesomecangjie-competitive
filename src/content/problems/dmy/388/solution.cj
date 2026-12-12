import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let line1 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line1[0]
    let k = line1[1]
    let s = reader.readln().getOrThrow()
    var cnt = Array<Int64>(3, { _ => 0 })
    var l: Int64 = 0
    var r: Int64 = 0
    var ans: Int64 = 0
    while (l < n) {
        while (r < n) {
            let c = Int64(s[r]) - 65
            cnt[c] += 1
            var maxc = cnt[0]
            if (cnt[1] > maxc) {
                maxc = cnt[1]
            }
            if (cnt[2] > maxc) {
                maxc = cnt[2]
            }
            if ((r - l + 1) - maxc > k) {
                cnt[c] -= 1
                break
            }
            r += 1
        }
        ans += r - l
        cnt[Int64(s[l]) - 65] -= 1
        l += 1
    }
    println(ans)
}
