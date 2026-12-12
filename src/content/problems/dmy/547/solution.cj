import std.env.*
import std.convert.*
import std.sort.*
import std.collection.*

main() {
    let reader = getStdIn()
    let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = parts[0]
    let k = parts[1]

    // 数位乘积的非零取值只含质因子 2、3、5、7，先枚举所有不超过 k 的这类数
    let vals = ArrayList<Int64>()
    var p2: Int64 = 1
    while (p2 <= k) {
        var p3: Int64 = p2
        while (p3 <= k) {
            var p5: Int64 = p3
            while (p5 <= k) {
                var p7: Int64 = p5
                while (p7 <= k) {
                    vals.add(p7)
                    p7 *= 7
                }
                p5 *= 5
            }
            p3 *= 3
        }
        p2 *= 2
    }
    let smooth = vals.toArray()
    sort(smooth)
    let s = smooth.size
    let zero = s
    let dead = s + 1
    let notStarted = s + 2
    let tot = s + 3

    let idx = HashMap<Int64, Int64>()
    for (i in 0..s) {
        idx[smooth[i]] = i
    }
    // tr[st * 10 + d]：状态 st 下追加数字 d 后的状态
    let tr = Array<Int64>(tot * 10, { _ => 0 })
    for (i in 0..s) {
        let v = smooth[i]
        tr[i * 10] = zero
        for (d in 1..=9) {
            let w = v * d
            if (w <= k) {
                tr[i * 10 + d] = idx[w]
            } else {
                tr[i * 10 + d] = dead
            }
        }
    }
    for (d in 0..10) {
        tr[zero * 10 + d] = zero
    }
    tr[dead * 10] = zero
    for (d in 1..=9) {
        tr[dead * 10 + d] = dead
    }
    tr[notStarted * 10] = notStarted
    for (d in 1..=9) {
        if (Int64(d) <= k) {
            tr[notStarted * 10 + d] = idx[Int64(d)]
        } else {
            tr[notStarted * 10 + d] = dead
        }
    }

    let digs = ArrayList<Int64>()
    var t = n
    while (t > 0) {
        digs.add(t % 10)
        t /= 10
    }
    let len = digs.size
    let dg = Array<Int64>(len, { _ => 0 })
    for (i in 0..len) {
        dg[i] = digs[len - 1 - i]
    }

    // f[r][st]：还剩 r 位任意填写时，从状态 st 出发能填出的合法后缀个数
    let f = Array<Array<Int64>>(len + 1, { _ => Array<Int64>(tot, { _ => 0 }) })
    for (i in 0..s) {
        f[0][i] = 1
    }
    f[0][zero] = 1
    for (r in 1..len) {
        for (st in 0..tot) {
            var sum: Int64 = 0
            for (d in 0..10) {
                sum += f[r - 1][tr[st * 10 + d]]
            }
            f[r][st] = sum
        }
    }

    var ans: Int64 = 0
    var st = notStarted
    for (i in 0..len) {
        for (d in 0..dg[i]) {
            ans += f[len - 1 - i][tr[st * 10 + d]]
        }
        st = tr[st * 10 + dg[i]]
    }
    if (st != dead && st != notStarted) {
        ans += 1
    }
    println(ans)
}
