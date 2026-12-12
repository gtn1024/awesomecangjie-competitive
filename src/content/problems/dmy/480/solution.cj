import std.env.*
import std.convert.*

var n: Int64 = 0
var p = Array<Int64>(1, { _ => 0 })
var mnL = Array<Int64>(1, { _ => 0 })
var mxL = Array<Int64>(1, { _ => 0 })
var pmnL = Array<Int64>(1, { _ => 0 })
var pmxL = Array<Int64>(1, { _ => 0 })
var mnR = Array<Int64>(1, { _ => 0 })
var mxR = Array<Int64>(1, { _ => 0 })
var pmnR = Array<Int64>(1, { _ => 0 })
var pmxR = Array<Int64>(1, { _ => 0 })
var cnt = Array<Int64>(1, { _ => 0 })

func count(L: Int64, R: Int64): Int64 {
    if (L > R) {
        return 0
    }
    if (L == R) {
        return 1
    }
    let M = (L + R) / 2
    var ans = count(L, M) + count(M + 1, R)

    var mn = p[M]
    var mx = p[M]
    var pmn = M
    var pmx = M
    var i = M
    while (i >= L) {
        let v = p[i]
        if (v < mn) {
            mn = v
            pmn = i
        }
        if (v > mx) {
            mx = v
            pmx = i
        }
        mnL[i] = mn
        mxL[i] = mx
        pmnL[i] = pmn
        pmxL[i] = pmx
        i -= 1
    }

    mn = p[M + 1]
    mx = p[M + 1]
    pmn = M + 1
    pmx = M + 1
    var j = M + 1
    while (j <= R) {
        let v = p[j]
        if (v < mn) {
            mn = v
            pmn = j
        }
        if (v > mx) {
            mx = v
            pmx = j
        }
        mnR[j] = mn
        mxR[j] = mx
        pmnR[j] = pmn
        pmxR[j] = pmx
        j += 1
    }

    var l = M
    while (l >= L) {
        let r = pmnL[l] + pmxL[l] - l
        if (r > M && r <= R) {
            if (mnR[r] > mnL[l] && mxR[r] < mxL[l]) {
                ans += 1
            }
        }
        l -= 1
    }

    var r = M + 1
    while (r <= R) {
        let w = pmnR[r] + pmxR[r] - r
        if (w >= L && w <= M) {
            if (mnL[w] > mnR[r] && mxL[w] < mxR[r]) {
                ans += 1
            }
        }
        r += 1
    }

    var lo = M + 1
    var hi = M
    l = M
    while (l >= L) {
        while (hi < R && mnR[hi + 1] > mnL[l]) {
            hi += 1
            cnt[hi - pmxR[hi]] += 1
        }
        while (lo <= hi && mxR[lo] <= mxL[l]) {
            cnt[lo - pmxR[lo]] -= 1
            lo += 1
        }
        ans += cnt[pmnL[l] - l]
        l -= 1
    }
    while (lo <= hi) {
        cnt[lo - pmxR[lo]] -= 1
        lo += 1
    }

    lo = M + 1
    hi = M
    l = M
    while (l >= L) {
        while (hi < R && mxR[hi + 1] < mxL[l]) {
            hi += 1
            cnt[hi - pmnR[hi]] += 1
        }
        while (lo <= hi && mnR[lo] >= mnL[l]) {
            cnt[lo - pmnR[lo]] -= 1
            lo += 1
        }
        ans += cnt[pmxL[l] - l]
        l -= 1
    }
    while (lo <= hi) {
        cnt[lo - pmnR[lo]] -= 1
        lo += 1
    }

    return ans
}

main() {
    let reader = getStdIn()
    n = Int64.parse(reader.readln().getOrThrow())
    p = Array<Int64>(n + 1, { _ => 0 })
    mnL = Array<Int64>(n + 1, { _ => 0 })
    mxL = Array<Int64>(n + 1, { _ => 0 })
    pmnL = Array<Int64>(n + 1, { _ => 0 })
    pmxL = Array<Int64>(n + 1, { _ => 0 })
    mnR = Array<Int64>(n + 1, { _ => 0 })
    mxR = Array<Int64>(n + 1, { _ => 0 })
    pmnR = Array<Int64>(n + 1, { _ => 0 })
    pmxR = Array<Int64>(n + 1, { _ => 0 })
    cnt = Array<Int64>(n + 1, { _ => 0 })
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ s: String => Int64.parse(s) })
    var i = 0
    while (i < n) {
        p[i + 1] = a[i]
        i += 1
    }
    println(count(1, n))
}
