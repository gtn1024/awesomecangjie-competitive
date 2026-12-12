import std.convert.*
import std.env.*
import std.sort.*
import std.collection.*

main(): Int64 {
    let reader = getStdIn()
    let q = Int64.parse(reader.readln().getOrThrow())
    let nums = ArrayList<Int64>()
    for (d1 in 1..=9) {
        var m: Int64 = 0
        while (m < d1) {
            let S = ArrayList<Int64>()
            var x = m + 1
            while (x < d1) {
                S.add(x)
                x += 1
            }
            let ks = S.size
            // 每个中间数字 2 位: 位0=进左半, 位1=进右半
            var total: Int64 = 1
            var tk = 2 * ks
            while (tk > 0) {
                total *= 2
                tk -= 1
            }
            var mask: Int64 = 0
            while (mask < total) {
                let leftMid = ArrayList<Int64>()
                let rightMid = ArrayList<Int64>()
                var b = 0
                while (b < ks) {
                    if (((mask >> (2 * b)) & 1) != 0) {
                        leftMid.add(S[b])
                    }
                    if (((mask >> (2 * b + 1)) & 1) != 0) {
                        rightMid.add(S[b])
                    }
                    b += 1
                }
                sort(leftMid, descending: true)
                sort(rightMid)
                let digits = ArrayList<Int64>()
                digits.add(d1)
                for (e in leftMid) {
                    digits.add(e)
                }
                digits.add(m)
                for (e in rightMid) {
                    digits.add(e)
                }
                digits.add(d1)
                let L = digits.size
                if (L >= 3) {
                    var val: Int64 = 0
                    var ok = true
                    for (idx in 0..L) {
                        if (val > 100000000000000000) {
                            ok = false
                            break
                        }
                        val = val * 10 + digits[idx]
                    }
                    if (ok && val > 0 && val <= 1000000000000000000) {
                        nums.add(val)
                    }
                }
                mask += 1
            }
            m += 1
        }
    }
    var arr = Array<Int64>(nums.size, { i => nums[i] })
    sort(arr)
    func ask(X: Int64): Int64 {
        var l: Int64 = 0
        var r: Int64 = arr.size
        while (l < r) {
            let mid = (l + r) / 2
            if (arr[mid] <= X) {
                l = mid + 1
            } else {
                r = mid
            }
        }
        return l
    }
    for (_ in 0..q) {
        let lr = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
        let ans = ask(lr[1]) - ask(lr[0] - 1)
        println(ans)
    }
    return 0
}
