import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let nums = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = nums[0]
    let k = nums[1]
    let x = nums[2]
    let s = reader.readln().getOrThrow().toRuneArray()

    var ans = 0
    var i = 0
    while (i < n) {
        var cnt = 0
        var j = 0
        while (j < k) {
            if (s[(i + j) % n] == r'#') {
                cnt += 1
            }
            j += 1
        }
        if (cnt == x) {
            ans += 1
        }
        i += 1
    }
    println(ans)
}
