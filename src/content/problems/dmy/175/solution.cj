import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line[0]
    let k = line[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // A_i <= 1e5，用频率数组统计出现次数
    let maxV: Int64 = 100001
    let cnt = Array<Int64>(maxV, { _ => 0 })
    for (x in a) {
        cnt[x] += 1
    }

    // 对每个出现次数 c > k 的数，需修改 c - k 个
    var ans: Int64 = 0
    for (i in 0..maxV) {
        if (cnt[i] > k) {
            ans += cnt[i] - k
        }
    }
    println(ans)
}
