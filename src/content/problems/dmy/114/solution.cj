import std.env.*
import std.convert.*

func lowerBound(arr: Array<Int64>, lo: Int64, hi: Int64, val: Int64): Int64 {
    var a = lo
    var b = hi
    while (a < b) {
        let mid = (a + b) / 2
        if (arr[mid] < val) {
            a = mid + 1
        } else {
            b = mid
        }
    }
    return a
}

func setLeaf(mn: Array<Int64>, size: Int64, idx: Int64, val: Int64): Unit {
    var k = size + idx
    mn[k] = val
    k = k / 2
    while (k >= 1) {
        let lv = mn[2 * k]
        let rv = mn[2 * k + 1]
        mn[k] = if (lv < rv) { lv } else { rv }
        k = k / 2
    }
}

// smallest index in [pos, D) whose leaf value < thresh, or -1
func findFirst(mn: Array<Int64>, size: Int64, D: Int64, buf: Array<Int64>, pos: Int64, thresh: Int64): Int64 {
    if (pos >= D) {
        return -1
    }
    var l = pos + size
    var r = D + size
    var cnt = 0
    while (l < r) {
        if (l % 2 == 1) {
            if (mn[l] < thresh) {
                var k = l
                while (k < size) {
                    k = 2 * k
                    if (mn[k] >= thresh) {
                        k = k + 1
                    }
                }
                return k - size
            }
            l = l + 1
        }
        if (r % 2 == 1) {
            r = r - 1
            buf[cnt] = r
            cnt = cnt + 1
        }
        l = l / 2
        r = r / 2
    }
    var t = cnt - 1
    while (t >= 0) {
        let k0 = buf[t]
        if (mn[k0] < thresh) {
            var k = k0
            while (k < size) {
                k = 2 * k
                if (mn[k] >= thresh) {
                    k = k + 1
                }
            }
            return k - size
        }
        t = t - 1
    }
    return -1
}

main() {
    let reader = getStdIn()
    let T = Int64.parse(reader.readln().getOrThrow())
    for (tt in 0..T) {
        let nq = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let nn = nq[0]
        let q = nq[1]
        let op = Array<Int64>(nn + 1, { _ => 0 })
        let xv = Array<Int64>(nn + 1, { _ => 0 })
        for (i in 1..(nn + 1)) {
            let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
            op[i] = line[0]
            xv[i] = line[1]
        }
        let lq = Array<Int64>(q, { _ => 0 })
        let rq = Array<Int64>(q, { _ => 0 })
        for (i in 0..q) {
            let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
            lq[i] = line[0]
            rq[i] = line[1]
        }

        let D = nn + 3
        // CSR of add positions per value (values in [0, n+2])
        let addCnt = Array<Int64>(D, { _ => 0 })
        for (i in 1..(nn + 1)) {
            if (op[i] == 1) {
                addCnt[xv[i]] = addCnt[xv[i]] + 1
            }
        }
        let aoff = Array<Int64>(D + 1, { _ => 0 })
        var s2: Int64 = 0
        for (v in 0..D) {
            aoff[v] = s2
            s2 = s2 + addCnt[v]
        }
        aoff[D] = s2
        let addData = Array<Int64>(nn, { _ => 0 })
        let curA = Array<Int64>(D, { _ => 0 })
        for (v in 0..D) {
            curA[v] = aoff[v]
        }
        for (i in 1..(nn + 1)) {
            if (op[i] == 1) {
                let v = xv[i]
                addData[curA[v]] = i
                curA[v] = curA[v] + 1
            }
        }

        // segment tree over values [0, D): leaf = last add position if present else -1
        var size = Int64(1)
        while (size < D) {
            size = size * 2
        }
        let INF = 1000000000000000000
        let mn = Array<Int64>(size * 2, { _ => INF })
        for (v in 0..D) {
            mn[size + v] = -1
        }
        var kk = size - 1
        while (kk >= 1) {
            let lv = mn[2 * kk]
            let rv = mn[2 * kk + 1]
            mn[kk] = if (lv < rv) { lv } else { rv }
            kk = kk - 1
        }

        // per value: last two touch positions and last add position (0 = none), as r grows
        let lastT = Array<Int64>(D, { _ => 0 })
        let secondT = Array<Int64>(D, { _ => 0 })
        let lastAdd = Array<Int64>(D, { _ => 0 })

        // counting sort queries by r
        let cntR = Array<Int64>(nn + 1, { _ => 0 })
        for (i in 0..q) {
            cntR[rq[i]] = cntR[rq[i]] + 1
        }
        let startR = Array<Int64>(nn + 1, { _ => 0 })
        var s3: Int64 = 0
        for (r in 1..(nn + 1)) {
            startR[r] = s3
            s3 = s3 + cntR[r]
        }
        let order = Array<Int64>(q, { _ => 0 })
        let curR = Array<Int64>(nn + 1, { _ => 0 })
        for (r in 1..(nn + 1)) {
            curR[r] = startR[r]
        }
        for (i in 0..q) {
            let r = rq[i]
            order[curR[r]] = i
            curR[r] = curR[r] + 1
        }

        let ans = Array<Int64>(q, { _ => 0 })
        let buf = Array<Int64>(64, { _ => 0 })
        var pr: Int64 = 0
        for (t in 0..q) {
            let qi = order[t]
            let l = lq[qi]
            let r = rq[qi]
            while (pr < r) {
                pr = pr + 1
                let v = xv[pr]
                secondT[v] = lastT[v]
                lastT[v] = pr
                if (op[pr] == 1) {
                    lastAdd[v] = pr
                    setLeaf(mn, size, v, pr)
                } else {
                    setLeaf(mn, size, v, -1)
                }
            }
            let m = findFirst(mn, size, D, buf, 0, l)
            // info for value m
            let mHas = lastT[m] >= l
            var mLastT: Int64 = 0
            var mSecondT: Int64 = -1
            var mSecondAdd = false
            var mCnt = false
            var mEarliest: Int64 = -1
            if (mHas) {
                mLastT = lastT[m]
                if (secondT[m] >= l) {
                    mSecondT = secondT[m]
                    mSecondAdd = op[mSecondT] == 1
                }
                mCnt = lastAdd[m] >= l
                let a0 = aoff[m]
                let a1 = aoff[m + 1]
                if (a0 < a1) {
                    let lb = lowerBound(addData, a0, a1, l)
                    if (lb < a1 && addData[lb] <= r) {
                        mEarliest = addData[lb]
                    }
                }
            }
            if (!mHas || !mCnt) {
                ans[qi] = m
            } else {
                let m1 = findFirst(mn, size, D, buf, m + 1, l)
                // info for value m1
                let nHas = lastT[m1] >= l
                var nLastT: Int64 = 0
                var nSecondT: Int64 = -1
                var nSecondAdd = false
                var nEarliest: Int64 = -1
                if (nHas) {
                    nLastT = lastT[m1]
                    if (secondT[m1] >= l) {
                        nSecondT = secondT[m1]
                        nSecondAdd = op[nSecondT] == 1
                    }
                    let a0 = aoff[m1]
                    let a1 = aoff[m1 + 1]
                    if (a0 < a1) {
                        let lb = lowerBound(addData, a0, a1, l)
                        if (lb < a1 && addData[lb] <= r) {
                            nEarliest = addData[lb]
                        }
                    }
                }
                var flipBoth = false
                if (nHas) {
                    // swap earliest add of m with last touch of m1
                    if (mLastT < nLastT) {
                        if (nSecondT != -1 && nSecondAdd && mEarliest != -1 && mEarliest < nSecondT) {
                            flipBoth = true
                        }
                    }
                    // swap earliest add of m1 with last touch of m
                    if (nLastT < mLastT) {
                        if (mSecondT != -1 && mSecondAdd && nEarliest != -1 && nEarliest < mSecondT) {
                            flipBoth = true
                        }
                    }
                }
                if (flipBoth) {
                    let m2 = findFirst(mn, size, D, buf, m1 + 1, l)
                    ans[qi] = m2
                } else {
                    ans[qi] = m1
                }
            }
        }
        for (i in 0..q) {
            println(ans[i])
        }
    }
}
