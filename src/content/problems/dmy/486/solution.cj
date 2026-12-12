import std.env.*
import std.sort.*

var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0
var glen: Int64 = 0

func nextInt(): Int64 {
    while (gpos < glen && Int64(gdata[gpos]) <= 32) {
        gpos += 1
    }
    var sign: Int64 = 1
    if (gpos < glen && Int64(gdata[gpos]) == 45) {
        sign = -1
        gpos += 1
    }
    var x: Int64 = 0
    while (gpos < glen && Int64(gdata[gpos]) > 32) {
        x = x * 10 + Int64(gdata[gpos]) - 48
        gpos += 1
    }
    return x * sign
}

func lowerBound(a: Array<Int64>, x: Int64): Int64 {
    var left: Int64 = 0
    var right = a.size
    while (left < right) {
        let mid = (left + right) / 2
        if (a[mid] < x) {
            left = mid + 1
        } else {
            right = mid
        }
    }
    return left
}

func bitUpdate(bit: Array<Int64>, size: Int64, pos0: Int64, v: Int64): Unit {
    var pos = pos0
    while (pos <= size) {
        if (v > bit[pos]) {
            bit[pos] = v
        }
        pos += pos & (-pos)
    }
}

func bitQuery(bit: Array<Int64>, pos0: Int64): Int64 {
    var pos = pos0
    var res: Int64 = -1
    while (pos > 0) {
        if (bit[pos] > res) {
            res = bit[pos]
        }
        pos -= pos & (-pos)
    }
    return res
}

main() {
    let reader = getStdIn()
    gdata = reader.readToEnd().getOrThrow().toArray()
    glen = gdata.size

    let n = nextInt()
    let k = nextInt()
    let s = Array<Int64>(n + 1, { _ => 0 })
    for (i in 1..=n) {
        s[i] = s[i - 1] + nextInt()
    }

    let vals = Array<Int64>(n + 1, { i: Int64 => s[i] })
    sort(vals)
    let size = vals.size

    let bit = Array<Int64>(size + 1, { _ => -1 })
    let lastEq = Array<Int64>(size + 1, { _ => -1 })

    var ans: Int64 = 0
    let c0 = lowerBound(vals, s[0]) + 1
    bitUpdate(bit, size, c0, 0)
    lastEq[c0] = 0
    for (r in 1..=n) {
        let c = lowerBound(vals, s[r]) + 1
        bitUpdate(bit, size, c, r)
        lastEq[c] = r
        // 需要 min_{t in [j, r]} s_t = s[r] - k
        let target = s[r] - k
        let lb = lowerBound(vals, target)
        let q = bitQuery(bit, lb)
        var v: Int64 = -1
        if (lb < size && vals[lb] == target) {
            v = lastEq[lb + 1]
        }
        if (v >= 0) {
            var hi = v
            if (hi > r - 1) {
                hi = r - 1
            }
            let lo = q + 1
            if (hi >= lo) {
                ans += hi - lo + 1
            }
        }
    }
    println(ans)
}
