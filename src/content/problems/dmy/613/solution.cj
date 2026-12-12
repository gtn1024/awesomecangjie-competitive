import std.sort.*
import std.convert.*
import std.env.*

func popcount(x: Int64): Int64 {
    var v = x
    var r: Int64 = 0
    while (v > 0) {
        r += v & 1
        v >>= 1
    }
    return r
}

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    let ss = Array<Int64>(nn, { _ => 0 })
    let cs = Array<Int64>(nn, { _ => 0 })
    let keys = Array<Int64>(nn, { _ => 0 })
    for (i in 0..nn) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let s = Int64.parse(parts[0])
        let c = Int64.parse(parts[1])
        var odd = s
        var k: Int64 = 0
        while (odd % 2 == 0) {
            odd /= 2
            k += 1
        }
        ss[i] = odd
        cs[i] = c
        keys[i] = k
    }
    let idx = Array<Int64>(nn, { i => i })
    sort(idx, key: { i => ss[i] * 64 + keys[i] })
    var ans: Int64 = 0
    var carry: Int64 = 0
    var prevOdd: Int64 = -1
    var prevK: Int64 = -1
    for (t in 0..nn) {
        let i = idx[t]
        if (ss[i] != prevOdd) {
            ans += popcount(carry)
            carry = 0
        } else {
            let d = keys[i] - prevK - 1
            if (d > 0) {
                let keep = carry >> d
                ans += popcount(carry) - popcount(keep)
                carry = keep
            }
        }
        let x = cs[i] + carry
        ans += x & 1
        carry = x >> 1
        prevOdd = ss[i]
        prevK = keys[i]
    }
    ans += popcount(carry)
    println(ans)
}
