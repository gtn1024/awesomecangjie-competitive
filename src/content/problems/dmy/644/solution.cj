import std.env.*
import std.fs.*
import std.io.*

func openInput(): InputStream {
    try { return File("/dev/stdin", OpenMode.Read) } catch (e: Exception) { }
    try { return File("/proc/self/fd/0", OpenMode.Read) } catch (e: Exception) { }
    try { return File("/dev/fd/0", OpenMode.Read) } catch (e: Exception) { }
    return getStdIn()
}

func min2(a: Int64, b: Int64): Int64 {
    if (a < b) { a } else { b }
}

func max2(a: Int64, b: Int64): Int64 {
    if (a > b) { a } else { b }
}

func solve(input: InputStream) {
    let buf = Array<Byte>(1048576, { _ => 0 })
    var n: Int64 = 0
    var m: Int64 = 0
    var grid = Array<Int32>(0, { _ => 0 })
    var valsSeen: Int64 = 0
    var firstA: Int64 = 0
    var lastA: Int64 = 0
    var x: Int64 = 0
    var neg = false
    var inNum = false

    while (true) {
        let got = input.read(buf)
        if (got <= 0) { break }
        for (i in 0..got) {
            let b = buf[i]
            if (b > UInt8(32)) {
                if (!inNum) { inNum = true; x = 0; neg = false }
                if (b == UInt8(45)) { neg = true } else { x = x * 10 + Int64(b) - 48 }
            } else if (inNum) {
                if (neg) { x = -x }
                if (valsSeen == 0) {
                    n = x
                } else if (valsSeen == 1) {
                    m = x
                    grid = Array<Int32>(n * m, { _ => 0 })
                } else {
                    let idx = valsSeen - 2
                    grid[idx] = Int32(x)
                    if (idx == 0) { firstA = x }
                    if (idx == n * m - 1) { lastA = x }
                }
                valsSeen += 1
                inNum = false
            }
        }
    }
    if (inNum) {
        if (neg) { x = -x }
        if (valsSeen == 0) {
            n = x
        } else if (valsSeen == 1) {
            m = x
            grid = Array<Int32>(n * m, { _ => 0 })
        } else {
            let idx = valsSeen - 2
            grid[idx] = Int32(x)
            if (idx == 0) { firstA = x }
            if (idx == n * m - 1) { lastA = x }
        }
    }

    let S = n + m
    if (S == 2) {
        println(firstA)
        return
    }

    let cmin = Array<Int64>(S + 1, { _ => 0 })
    let cmax = Array<Int64>(S + 1, { _ => 0 })
    for (s in 2..=S) {
        cmin[s] = max2(1, s - n)
        cmax[s] = min2(m, s - 1)
    }

    let pref = Array<Int64>(m + 2, { _ => 0 })
    let NEG: Int64 = -2305843009213693952
    let dpSize = (m + 3) * 2
    var dp = Array<Int64>(dpSize, { _ => NEG })
    var ndp = Array<Int64>(dpSize, { _ => NEG })

    for (j3 in 1..=2) {
        if (j3 >= cmin[3] && j3 <= cmax[3]) {
            dp[2 + (j3 - 1)] = 0
        }
    }

    let stepIdx = m - 1
    for (s in 3..S) {
        let cmins = cmin[s]
        let cmaxs = cmax[s]
        let cnt = cmaxs - cmins + 1
        var idx = (s - cmins - 1) * m + (cmins - 1)
        var k: Int64 = 1
        while (k <= cnt) {
            pref[k] = pref[k - 1] + Int64(grid[idx])
            idx -= stepIdx
            k += 1
        }
        let Ts = pref[cnt]

        for (i in 0..dpSize) { ndp[i] = NEG }
        let cminNext = cmin[s + 1]
        let cmaxNext = cmax[s + 1]
        let loJm = max2(1, s - 1 - n)
        let hiJm = min2(m, s - 1)
        for (jm in loJm..=hiJm) {
            for (b in 0..2) {
                let cur = dp[jm * 2 + b]
                if (cur == NEG) { continue }
                let j0 = jm + b
                if (j0 < cmins || j0 > cmaxs) { continue }
                for (j1 in j0..=(j0 + 1)) {
                    if (j1 < cminNext || j1 > cmaxNext) { continue }
                    let hiB = min2(cmaxs, min2(jm - 1, j1 - 2))
                    var sumB: Int64 = 0
                    if (hiB >= cmins) {
                        sumB = pref[hiB - cmins + 1]
                    }
                    let loA = max2(cmins, max2(jm + 2, j1 + 1))
                    var sumA: Int64 = 0
                    if (loA <= cmaxs) {
                        var pA: Int64 = 0
                        if (loA > cmins) {
                            pA = pref[loA - cmins]
                        }
                        sumA = Ts - pA
                    }
                    let w = Ts - sumB - sumA
                    let idx2 = j0 * 2 + (j1 - j0)
                    if (cur + w > ndp[idx2]) {
                        ndp[idx2] = cur + w
                    }
                }
            }
        }
        let tmp = dp
        dp = ndp
        ndp = tmp
    }

    var bestLast = NEG
    let loJm = max2(1, S - 1 - n)
    let hiJm = min2(m, S - 1)
    for (jm in loJm..=hiJm) {
        for (b in 0..2) {
            if (jm + b == m && dp[jm * 2 + b] > bestLast) {
                bestLast = dp[jm * 2 + b]
            }
        }
    }
    println(firstA + lastA + bestLast)
}

main() {
    solve(openInput())
}
