import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let a = line[0]
    let b = line[1]
    let x = line[2]

    // j*a + k*b <= x，枚举 k，统计满足条件的 j >= 0 的个数
    var ans: Int64 = 0
    var k: Int64 = 0
    while (k * b <= x) {
        let rem = x - k * b
        ans += rem / a + 1
        k += 1
    }
    println(ans)
}
