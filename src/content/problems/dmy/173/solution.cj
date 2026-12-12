import std.env.*
import std.convert.*

main(): Int64 {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]
    let k = first[2]
    let R = n * m
    let W = (k + 63) / 64

    // rows[cell] 为覆盖该格子的矩形位集，rhs[cell] 为矩阵初值 A[cell]
    let rows = Array<Array<UInt64>>(R, { _ => Array<UInt64>(W, { _ => 0 }) })
    let rhs = Array<Int64>(R, { _ => 0 })
    for (i in 0..n) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        for (j in 0..m) {
            rhs[i * m + j] = line[j]
        }
    }
    for (i in 0..k) {
        let q = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let x1 = q[0] - 1
        let y1 = q[1] - 1
        let x2 = q[2] - 1
        let y2 = q[3] - 1
        let bit = UInt64(1) << UInt64(i % 64)
        let w = i / 64
        var x = x1
        while (x <= x2) {
            var y = y1
            while (y <= y2) {
                rows[x * m + y][w] = rows[x * m + y][w] | bit
                y += 1
            }
            x += 1
        }
    }

    // 高斯-约当消元：每列找一个主元行，并消去所有其他行
    let pivotRow = Array<Int64>(k, { _ => -1 })
    var cur = 0
    for (c in 0..k) {
        let w = c / 64
        let bit = UInt64(1) << UInt64(c % 64)
        var piv = -1
        var r = cur
        while (r < R) {
            if ((rows[r][w] & bit) != 0) {
                piv = r
                break
            }
            r += 1
        }
        if (piv == -1) {
            continue
        }
        let tmpRow = rows[cur]
        rows[cur] = rows[piv]
        rows[piv] = tmpRow
        let tmpRhs = rhs[cur]
        rhs[cur] = rhs[piv]
        rhs[piv] = tmpRhs
        var rr = 0
        while (rr < R) {
            if (rr != cur && (rows[rr][w] & bit) != 0) {
                var ww = 0
                while (ww < W) {
                    rows[rr][ww] = rows[rr][ww] ^ rows[cur][ww]
                    ww += 1
                }
                rhs[rr] = rhs[rr] ^ rhs[cur]
            }
            rr += 1
        }
        pivotRow[c] = cur
        cur += 1
    }

    // 非主元行的系数全为 0（自由变量取 0），其右侧必须为 0
    var r = cur
    while (r < R) {
        if (rhs[r] != 0) {
            println("No")
            return 0
        }
        r += 1
    }

    let sol = Array<Int64>(k, { _ => 0 })
    for (c in 0..k) {
        let pr = pivotRow[c]
        if (pr >= 0) {
            sol[c] = rhs[pr]
        }
    }
    println("Yes")
    for (i in 0..k) {
        if (i > 0) {
            print(" ")
        }
        print(sol[i])
    }
    println()
    return 0
}
