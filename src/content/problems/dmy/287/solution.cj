import std.env.*
import std.sort.*

// 快速整型读取：一次性读入全部输入，按字节解析
class FastReader {
    let data: String
    var idx: Int64

    init(data: String) {
        this.data = data
        this.idx = 0
    }

    func nextInt(): Int64 {
        let n = Int64(data.size)
        while (idx < n && data[idx] <= 32u8) {
            idx += 1
        }
        var neg = false
        if (idx < n && data[idx] == 45u8) {
            neg = true
            idx += 1
        }
        var v: Int64 = 0
        while (idx < n && data[idx] >= 48u8 && data[idx] <= 57u8) {
            v = v * 10 + Int64(data[idx] - 48u8)
            idx += 1
        }
        if (neg) {
            v = -v
        }
        return v
    }
}

main() {
    let reader = FastReader(getStdIn().readToEnd().getOrThrow())
    let t = reader.nextInt()
    for (_ in 0..t) {
        let n = reader.nextInt()
        // 设 x_i 为下标 i 处操作的值，则需 x_i - 2x_{i-1} + x_{i-2} = b_i - a_i
        let a = Array<Int64>(n, { _ => 0 })
        for (i in 0..n) {
            a[i] = reader.nextInt()
        }
        var sumD: Int64 = 0
        // 令 y_i = x_i - x_{i-1}，则 d_i = y_i - y_{i-1}
        // y[0] = 0, y[i] = y[i-1] + d[i]，Σd = 0 保证 (I-S)y = d 有整数解
        let y = Array<Int64>(n, { _ => 0 })
        var sumY: Int64 = 0
        var prevY: Int64 = 0
        for (i in 0..n) {
            let di = reader.nextInt() - a[i]
            sumD += di
            if (i >= 1) {
                prevY = prevY + di
                y[i] = prevY
                sumY += prevY
            }
        }
        if (sumD != 0) {
            println(-1)
            continue
        }
        // 还需 Σ(y + c) = 0 有整数 c（循环边界条件）
        if (sumY % n != 0) {
            println(-1)
            continue
        }
        let cy = -sumY / n
        // 还原一组特解 x：x[0] = 0, x[i] = x[i-1] + y[i] + cy
        let x = Array<Int64>(n, { _ => 0 })
        var prevX: Int64 = 0
        for (i in 1..n) {
            prevX = prevX + y[i] + cy
            x[i] = prevX
        }
        // 通解为 x + c，最小化 Σ|x_i + c|，c 取中位数
        sort(x)
        let m = x[n / 2]
        var ans: Int64 = 0
        for (i in 0..n) {
            var diff = x[i] - m
            if (diff < 0) {
                diff = -diff
            }
            ans += diff
        }
        println(ans)
    }
}
