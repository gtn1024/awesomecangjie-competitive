import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow().split(" ", removeEmpty: true)[0])
    let nn = n
    // minp[x]: x 的最小质因子，埃氏筛求得
    let minp = Array<Int64>(nn + 1, { _ => 0 })
    var i = 2
    while (i <= nn) {
        if (minp[i] == 0) {
            // i 是质数，用它标记所有还没被更小质因子标记的倍数
            var j = i
            while (j <= nn) {
                if (minp[j] == 0) {
                    minp[j] = i
                }
                j += i
            }
        }
        i += 1
    }
    // fa[1] = 0，fa[x] = x / minp[x]
    print(0)
    var x = 2
    while (x <= nn) {
        print(" ")
        print(x / minp[x])
        x += 1
    }
    println()
}
