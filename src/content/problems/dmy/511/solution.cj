import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()

    let successor = Array<Int64>(n, { _ => 0 })
    let nxt = Array<Int64>(26, { _ => n + 1 })
    var i = n - 1
    while (i >= 0) {
        let c = Int64(s[i]) - 97
        successor[i] = nxt[c]
        nxt[c] = i + 1
        i -= 1
    }

    let last = Array<Int64>(26, { _ => 0 })
    let order = Array<Int64>(26, { _ => 0 })
    var kinds: Int64 = 0
    var answer = n * (n + 1) / 2
    for (k in 1..n) {
        let c = Int64(s[k - 1]) - 97
        var at: Int64 = 0
        while (at < kinds && order[at] != c) {
            at += 1
        }
        if (at == kinds) {
            kinds += 1
        }
        var j = at
        while (j > 0) {
            order[j] = order[j - 1]
            j -= 1
        }
        order[0] = c
        last[c] = k
        nxt[c] = successor[k - 1]
        var limit = n + 1
        var idx: Int64 = 0
        while (idx < kinds) {
            if (nxt[order[idx]] < limit) {
                limit = nxt[order[idx]]
            }
            if (limit == k + 1) {
                break
            }
            var lower: Int64 = 0
            if (idx + 1 < kinds) {
                lower = last[order[idx + 1]]
            }
            answer += (last[order[idx]] - lower) * (limit - k - 1)
            idx += 1
        }
    }
    println(answer)
}
