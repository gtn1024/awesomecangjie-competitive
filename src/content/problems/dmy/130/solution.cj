import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()

    // 统计 '1' 的个数
    var cnt: Int64 = 0
    for (r in s.toRuneArray()) {
        if (r == r'1') {
            cnt += 1
        }
    }

    // 计算 2^n - 1
    var pow: Int64 = 1
    for (_ in 0..n) {
        pow = pow * 2
    }

    let ans = cnt * (pow - 1)
    println(ans)
}
