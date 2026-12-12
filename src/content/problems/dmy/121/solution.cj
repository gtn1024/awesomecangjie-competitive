import std.convert.*
import std.collection.*
import std.env.*

class Solver {
    var k: Int64
    var memo: HashMap<String, Int64>

    init(k: Int64) {
        this.k = k
        this.memo = HashMap<String, Int64>()
    }

    // h[c]：出现次数恰好为 c 的数字个数（c = 0..19），h[0] 为尚未出现的数字个数
    func goodHist(h: Array<Int64>): Int64 {
        var mx: Int64 = 0
        var mn: Int64 = 100
        var c: Int64 = 1
        while (c <= 19) {
            if (h[c] > 0) {
                if (c > mx) { mx = c }
                if (c < mn) { mn = c }
            }
            c = c + 1
        }
        if (mx - mn <= this.k) { return 1 }
        return 0
    }

    func encode(rem: Int64, h: Array<Int64>): String {
        let sb = StringBuilder()
        sb.append(rem)
        sb.append('|')
        var c: Int64 = 0
        while (c <= 19) {
            sb.append(h[c])
            sb.append(',')
            c = c + 1
        }
        return sb.toString()
    }

    // 自由位 DP：还剩 rem 位任选，h 为当前出现次数直方图，started 表示数字是否已开始
    func dp(rem: Int64, h: Array<Int64>, started: Int64): Int64 {
        if (rem == 0) {
            if (started == 0) { return 0 }
            return this.goodHist(h)
        }
        match (this.memo.get(this.encode(rem, h))) {
            case Some(v) => return v
            case None => ()
        }
        var total: Int64 = 0
        if (started == 0) {
            // 这一位填 0：仍是前导零
            total += this.dp(rem - 1, h, 0)
            // 这一位填 1..9：数字开始，有 9 种选择
            h[0] -= 1
            h[1] += 1
            total += 9 * this.dp(rem - 1, h, 1)
            h[1] -= 1
            h[0] += 1
        } else {
            // 选一个出现次数为 c 的数字，共 h[c] 种选择
            var c: Int64 = 0
            while (c <= 18) {
                if (h[c] > 0) {
                    let cnt = h[c]
                    h[c] = cnt - 1
                    h[c + 1] = h[c + 1] + 1
                    total += cnt * this.dp(rem - 1, h, 1)
                    h[c + 1] = h[c + 1] - 1
                    h[c] = cnt
                }
                c = c + 1
            }
        }
        this.memo.add(this.encode(rem, h), total)
        return total
    }

    func histOf(cntv: Array<Int64>): Array<Int64> {
        let h = Array<Int64>(20, { _ => 0 })
        var e: Int64 = 0
        while (e < 10) {
            h[cntv[e]] = h[cntv[e]] + 1
            e = e + 1
        }
        return h
    }

    // 统计 [1, n] 中好数的个数
    func calc(n: Int64): Int64 {
        if (n <= 0) { return 0 }
        // 拆分数位
        var x = n
        var cnt: Int64 = 0
        var y = n
        while (y > 0) {
            cnt += 1
            y = y / 10
        }
        let L = cnt
        let ds = Array<Int64>(L, { _ => 0 })
        x = n
        var i = L - 1
        while (i >= 0) {
            ds[i] = x % 10
            x = x / 10
            i = i - 1
        }
        this.memo = HashMap<String, Int64>()
        let cntv = Array<Int64>(10, { _ => 0 })
        var started: Int64 = 0
        var total: Int64 = 0
        var pos: Int64 = 0
        while (pos < L) {
            let nd = ds[pos]
            var d: Int64 = 0
            while (d < nd) {
                // 这一位填 d，之后各位自由
                var st2 = started
                let cntv2 = Array<Int64>(10, { i: Int64 => cntv[i] })
                if (st2 == 0 && d == 0) {
                    // 前导零，数字仍未开始
                } else if (st2 == 0) {
                    cntv2[d] = 1
                    st2 = 1
                } else {
                    cntv2[d] = cntv2[d] + 1
                }
                total += this.dp(L - pos - 1, this.histOf(cntv2), st2)
                d = d + 1
            }
            // 这一位继续贴住 n 的前缀
            let d2 = nd
            if (started == 0) {
                cntv[d2] = 1
                started = 1
            } else {
                cntv[d2] = cntv[d2] + 1
            }
            pos = pos + 1
        }
        // n 本身
        total += this.goodHist(this.histOf(cntv))
        return total
    }
}

func solve(reader: ConsoleReader): Unit {
    let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let l = parts[0]
    let r = parts[1]
    let k = parts[2]
    let solver = Solver(k)
    let ans = solver.calc(r) - solver.calc(l - 1)
    println(ans)
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    var i: Int64 = 0
    while (i < t) {
        solve(reader)
        i += 1
    }
}
