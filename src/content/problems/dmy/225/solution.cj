import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    // 位权 T_i = (3^(i+1) - 1) / 2，递推 T_{i+1} = 3*T_i + 1，T_0 = 1
    // 从个位（字符串末尾）开始处理
    var weight: Int64 = 1
    var answer: Int64 = 0
    var i = n - 1
    while (i >= 0) {
        let digit = Int64(UInt32(s.toRuneArray()[Int64(i)]) - UInt32(r'0'))
        answer += digit * weight
        weight = 3 * weight + 1
        i -= 1
    }
    println(answer)
}
