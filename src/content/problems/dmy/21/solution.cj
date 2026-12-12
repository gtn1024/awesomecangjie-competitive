import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    reader.readln().getOrThrow()
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let cnt = Array<Int64>(1000001, { _ => 0 })
    for (v in a) {
        var x = v
        var i: Int64 = 2
        while (i * i <= x) {
            if (x % i == 0) {
                var k: Int64 = 0
                while (x % i == 0) {
                    x = x / i
                    k = k + 1
                }
                cnt[i] = cnt[i] + k
            }
            i = i + 1
        }
        if (x > 1) {
            cnt[x] = cnt[x] + 1
        }
    }
    var first = true
    for (i in 2..1000001) {
        if (cnt[i] != 0) {
            if (first) {
                first = false
            } else {
                print(" ")
            }
            print(i)
            print(" ")
            print(cnt[i])
        }
    }
    println()
}
