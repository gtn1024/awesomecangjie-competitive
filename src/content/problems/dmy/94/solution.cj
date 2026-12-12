import std.env.*

// 预分配大缓冲，分块读入全部字节，返回 (缓冲, 有效长度)。
// 大输入下逐行 split 较慢，这里一次性读入再扫描整数。
func readAll(reader: ConsoleReader): (Array<UInt8>, Int64) {
    let cap: Int64 = 32 * 1024 * 1024
    let buf = Array<UInt8>(cap, { _ => 0 })
    var total: Int64 = 0
    let chunk = Array<UInt8>(1 << 16, { _ => 0 })
    while (true) {
        let got = reader.read(chunk)
        if (got <= 0) {
            break
        }
        // copyTo(dest, srcOffset, destOffset, length)
        chunk.copyTo(buf, Int64(0), total, got)
        total = total + got
    }
    return (buf, total)
}

main() {
    let reader = getStdIn()
    let (bytes, m) = readAll(reader)
    // 单趟扫描解析整数；最坏 T(1+2n) <= 2e6，预分配 2.2e6 足够
    let nums = Array<Int64>(2200000, { _ => 0 })
    var cnt: Int64 = 0
    var i: Int64 = 0
    while (i < m) {
        var c = bytes[i]
        while (i < m && (c < 48 || c > 57)) {
            i = i + 1
            if (i < m) { c = bytes[i] }
        }
        if (i >= m) { break }
        var v: Int64 = 0
        while (i < m && c >= 48 && c <= 57) {
            v = v * 10 + Int64(c - 48)
            i = i + 1
            if (i < m) { c = bytes[i] }
        }
        nums[cnt] = v
        cnt = cnt + 1
    }
    var p: Int64 = 0
    let t = nums[p]
    p = p + 1
    for (_ in 0..t) {
        let n = nums[p]
        p = p + 1
        let baseA = p
        let baseB = p + n
        // 倒推：need 表示通过第 j+1..n 关所需的最小能量
        var need: Int64 = 0
        var j = n - 1
        while (j >= 0) {
            let bj = nums[baseB + j]
            let twoB = bj * 2
            // 设过第 j 关后剩余 y，则 y + min(y, bj) >= need
            // need <= 2*bj 时 y = ceil(need/2)；否则 y = need - bj
            let y = if (need <= twoB) { (need + 1) / 2 } else { need - bj }
            need = y + nums[baseA + j]
            j = j - 1
        }
        println(need)
        p = baseB + n
    }
}
