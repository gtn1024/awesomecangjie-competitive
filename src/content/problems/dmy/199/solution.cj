import std.convert.*
import std.env.*

// [R33B] 中位数
// 只关心每个数与 s 的相对大小。最优插入策略：只插入 s 本身。
// 设最终 <s 有 L 个，=s 有 E+x 个 (>=1)，>s 有 G 个。
// 中位数位置 k=floor((m+1)/2) 需落在 s 占据的区间 [L+1, L+E+x]：
//   cond1: k >= L+1  =>  x >= L+1-E-G
//   cond2: k <= L+E+x =>  x >= G-L-E
//   保证至少一个 s: x >= 1-E
// 答案 = max(0, 1-E, L+1-E-G, G-L-E)。
func solve(reader: ConsoleReader): Int64 {
    let header = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let s = Int64.parse(header[1])
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var less = Int64(0)
    var eq = Int64(0)
    var great = Int64(0)
    for (x in a) {
        if (x < s) {
            less++
        } else if (x == s) {
            eq++
        } else {
            great++
        }
    }
    var ans = Int64(0)
    let t1 = 1 - eq
    if (t1 > ans) {
        ans = t1
    }
    let t2 = less + 1 - eq - great
    if (t2 > ans) {
        ans = t2
    }
    let t3 = great - less - eq
    if (t3 > ans) {
        ans = t3
    }
    return ans
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    var i = Int64(0)
    while (i < t) {
        println("${solve(reader)}")
        i++
    }
}
