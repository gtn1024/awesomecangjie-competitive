import std.env.*
import std.collection.*

// 大数（十进制位，低位在前，每位 0-9）。
class BigNumber {
    var digits: ArrayList<Int64>

    init() {
        digits = ArrayList<Int64>()
    }

    // digits = result*base + cv （从零开始）。
    func mulAdd(base: Int64, cv: Int64): Unit {
        var carry: Int64 = cv
        var i: Int64 = 0
        while (i < digits.size) {
            var cur = digits[i] * base + carry
            digits[i] = cur % 10
            carry = cur / 10
            i += 1
        }
        while (carry > 0) {
            digits.add(carry % 10)
            carry = carry / 10
        }
    }

    // 转十进制字符串（去前导零，全零返回 "0"）。
    func toString(): String {
        if (digits.size == 0) {
            return "0"
        }
        var sb = StringBuilder()
        var i = digits.size - 1
        while (i >= 0) {
            sb.append(digits[i])
            i -= 1
        }
        return sb.toString()
    }
}

main() {
    let reader = getStdIn()
    let s = reader.readln().getOrThrow()
    // 计算每个字节的数值（非法记为 -1）。ASCII 字节即可。
    let n = s.size
    var values = Array<Int64>(n, { _ => -1 })
    var idx = 0
    for (b in s) {
        var v: Int64
        let bi = Int64(b)
        if (bi >= 48 && bi <= 57) {
            v = bi - 48
        } else if (bi >= 65 && bi <= 70) {
            v = bi - 55
        } else {
            v = -1
        }
        values[idx] = v
        idx += 1
    }
    let bases = [2, 8, 10, 16]
    var results = ArrayList<String>()
    for (base in bases) {
        var ok = true
        var i = 0
        while (i < n) {
            if (values[i] < 0 || values[i] >= base) {
                ok = false
                break
            }
            i += 1
        }
        if (ok) {
            let bn = BigNumber()
            var j = 0
            while (j < n) {
                bn.mulAdd(Int64(base), values[j])
                j += 1
            }
            results.add(bn.toString())
        }
    }
    // 用 HashSet 精确去重。
    var seen = HashSet<String>()
    for (r in results) {
        seen.add(r)
    }
    println(seen.size)
}
