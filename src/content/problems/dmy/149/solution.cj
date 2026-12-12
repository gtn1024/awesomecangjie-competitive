import std.env.*
import std.convert.*

main(): Int64 {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let lens = Array<Int64>(n, { _ => 0 })
    var maxLen: Int64 = 0
    var i: Int64 = 0
    while (i < n) {
        let line = reader.readln().getOrThrow()
        // 校验：整行必须都是 #
        var allHash = true
        let hashByte = UInt8(35)
        for (ch in line) {
            if (ch != hashByte) {
                allHash = false
                break
            }
        }
        if (!allHash) {
            println("No")
            return 0
        }
        let L = line.size
        lens[i] = L
        if (L > maxLen) {
            maxLen = L
        }
        i += 1
    }

    // 检查非递增
    var j: Int64 = 1
    while (j < n) {
        if (lens[j] > lens[j - 1]) {
            println("No")
            return 0
        }
        j += 1
    }

    // 共轭：第 k 行（1-indexed, k=1..maxLen）长度 = 满足 lens[i] >= k 的行数
    // 因 lens 非递增，可用 cnt[l] 表示长度恰为 l 的行数，从大到小累加
    // count[k] = #{i : lens[i] >= k}
    let cnt = Array<Int64>(maxLen + 2, { _ => 0 })
    var t: Int64 = 0
    while (t < n) {
        cnt[lens[t]] += 1
        t += 1
    }
    // suffix sum
    var suffix = Array<Int64>(maxLen + 2, { _ => 0 })
    var k = maxLen
    while (k >= 1) {
        suffix[k] = suffix[k + 1] + cnt[k]
        k -= 1
    }

    println("Yes")
    var m: Int64 = 1
    while (m <= maxLen) {
        var c = suffix[m]
        while (c > 0) {
            print('#')
            c -= 1
        }
        println()
        m += 1
    }
    return 0
}
