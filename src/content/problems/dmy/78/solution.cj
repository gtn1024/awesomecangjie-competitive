import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let p1 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = p1[0]
    let m = p1[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let p3 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let kk = p3[0]
    let b = p3[1]
    let c = p3[2]

    let nn = n + 1 // 虚拟题 n+1
    let size = nn + 1
    let NEG = Int64.Min / 2
    var prevdp = Array<Int64>(size, { _ => NEG })
    var curdp = Array<Int64>(size, { _ => NEG })
    prevdp[0] = 0

    var j = Int64(1)
    while (j <= m + 1) {
        var t = 0
        while (t < size) {
            curdp[t] = NEG
            t = t + 1
        }
        var iStart = j
        var iEnd = n
        if (j == m + 1) {
            iStart = nn
            iEnd = nn
        }

        // 前缀最大 g[x] = max_{0<=y<=x}(prevdp[y] + c*y)
        var gArr = Array<Int64>(size, { _ => NEG })
        var gBest = NEG
        var gg = 0
        while (gg < size) {
            if (prevdp[gg] > NEG + 1) {
                let val = prevdp[gg] + c * gg
                if (val > gBest) {
                    gBest = val
                }
            }
            gArr[gg] = gBest
            gg = gg + 1
        }

        // 单调队列：x 按 prevdp[x]+b*x 递减
        var dqIdx = Array<Int64>(size, { _ => 0 })
        var head = 0
        var tail = 0
        var nextPush = 0

        var i = iStart
        while (i <= iEnd) {
            while (nextPush <= i - 1) {
                if (prevdp[nextPush] > NEG + 1) {
                    let newKey = prevdp[nextPush] + b * nextPush
                    while (tail > head) {
                        let backx = dqIdx[tail - 1]
                        if (prevdp[backx] + b * backx <= newKey) {
                            tail = tail - 1
                        } else {
                            break
                        }
                    }
                    dqIdx[tail] = nextPush
                    tail = tail + 1
                }
                nextPush = nextPush + 1
            }

            var ai = Int64(0)
            if (i <= n) {
                ai = a[i - 1]
            }
            var best = NEG
            let lo = i - kk

            // 窗口内：i-kk<=x<=i-1，扣 b*L
            if (tail > head) {
                while (tail > head && dqIdx[head] < lo) {
                    head = head + 1
                }
                if (tail > head) {
                    let qx = dqIdx[head]
                    let val2 = ai - b * (i - 1) + prevdp[qx] + b * qx
                    if (val2 > best) {
                        best = val2
                    }
                }
            }
            // 窗口外：0<=x<=i-kk-1，扣 b*k + c*(L-k)
            let gi = i - kk - 1
            if (gi >= 0) {
                if (gArr[gi] > NEG + 1) {
                    let val3 = ai - b * kk - c * (i - kk - 1) + gArr[gi]
                    if (val3 > best) {
                        best = val3
                    }
                }
            }
            curdp[i] = best
            i = i + 1
        }

        let tmp = prevdp
        prevdp = curdp
        curdp = tmp
        j = j + 1
    }

    println("${prevdp[nn]}")
}
