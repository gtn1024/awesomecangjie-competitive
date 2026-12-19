import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let s = reader.readln().getOrThrow()
    let n = Int64.parse(reader.readln().getOrThrow())
    let chars = s.toRuneArray()
    let len = chars.size
    let neg: Int64 = -1
    var maxVal: Int64 = 0
    for (i in 0..len) {
        maxVal = maxVal * 2 + (if (chars[i] == r'0') { 0 } else { 1 })
    }
    var ans: Int64 = maxVal
    if (maxVal > n) {
        var tight: Int64 = 0
        var less: Int64 = neg
        for (i in 0..len) {
            let w: Int64 = Int64(1) << (len - 1 - i)
            let nb: Int64 = (n / w) % 2
            var ntight: Int64 = neg
            var nless: Int64 = neg
            var lo: Int64 = 0
            var hi: Int64 = 1
            if (chars[i] == r'0') {
                hi = 0
            } else if (chars[i] == r'1') {
                lo = 1
            }
            for (b in lo..=hi) {
                if (tight >= 0) {
                    if (b < nb) {
                        if (nless < tight + b * w) {
                            nless = tight + b * w
                        }
                    } else if (b == nb) {
                        if (ntight < tight + b * w) {
                            ntight = tight + b * w
                        }
                    }
                }
                if (less >= 0) {
                    if (nless < less + b * w) {
                        nless = less + b * w
                    }
                }
            }
            tight = ntight
            less = nless
        }
        ans = if (tight > less) {
            tight
        } else {
            less
        }
    }
    println(ans)
}
