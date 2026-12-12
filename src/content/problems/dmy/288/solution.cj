import std.env.*
import std.convert.*

const MOD: Int64 = 1000000007

main() {
    let reader = getStdIn()
    let input = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = input[0]
    let m = input[1]
    let size = n + 2

    // good[k] / bad[k]：当前后缀合法 / 不合法，且接续颜色集合大小为 k 的方案数
    var good = Array<Int64>(size, { _ => 0 })
    var bad = Array<Int64>(size, { _ => 0 })
    var nextGood = Array<Int64>(size, { _ => 0 })
    var nextBad = Array<Int64>(size, { _ => 0 })
    good[0] = 1

    var len: Int64 = 0
    while (len < n) {
        let limit = if (len < m) { len } else { m }
        var k: Int64 = 0
        while (k <= limit + 1) {
            nextGood[k] = 0
            nextBad[k] = 0
            k = k + 1
        }

        k = 0
        while (k <= limit) {
            let inside = k
            let outside = m - k
            nextGood[k] = (nextGood[k] + (good[k] + bad[k]) % MOD * inside) % MOD
            nextBad[k] = (nextBad[k] + bad[k] * outside) % MOD
            nextBad[k + 1] = (nextBad[k + 1] + good[k] * outside) % MOD
            k = k + 1
        }

        let tempGood = good
        good = nextGood
        nextGood = tempGood
        let tempBad = bad
        bad = nextBad
        nextBad = tempBad
        len = len + 1
    }

    let limit = if (n < m) { n } else { m }
    var answer: Int64 = 0
    var k: Int64 = 0
    while (k <= limit) {
        answer = (answer + good[k]) % MOD
        k = k + 1
    }
    println(answer)
}
