import std.console.*
import std.convert.*
import std.collection.*

main() {
    let reader = Console.stdIn
    let t = Int64.parse(reader.readln().getOrThrow())
    let limit = Int64(2000000000000000000) // 2e18，防止 len 预处理溢出
    for (_ in 0..t) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let l = Int64.parse(parts[0])
        let k = Int64.parse(parts[1])
        let s0 = reader.readln().getOrThrow().toRuneArray()
        // 预处理每层长度，直到 >= k
        var lenList = ArrayList<Int64>()
        var cur = l
        lenList.add(cur)
        while (cur < k && cur < limit) {
            cur = cur * 2 + 1
            lenList.add(cur)
        }
        // 从最深层开始递归下降
        var level = Int64(lenList.size - 1)
        var kk = k
        var shift = Int64(0)
        var done = false
        while (level > 0) {
            let prevLen = lenList[level - 1]
            let mid = prevLen + 1
            if (kk == mid) {
                let c = shift % 26 + 97
                println(Rune(UInt32(c)))
                done = true
                break
            } else if (kk < mid) {
                level = level - 1
            } else {
                kk = kk - mid
                shift = shift + 1
                level = level - 1
            }
        }
        if (!done) {
            // level == 0，落到 s_0[kk-1]
            let base = Int64(UInt32(s0[kk - 1])) - 97
            let c = (base + shift) % 26 + 97
            println(Rune(UInt32(c)))
        }
    }
}
