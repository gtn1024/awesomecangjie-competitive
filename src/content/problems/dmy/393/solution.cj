import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow().toRuneArray()
    let t = reader.readln().getOrThrow().toRuneArray()
    var ans = 0
    var i = Int64(0)
    while (i < n) {
        if (s[i] != t[i]) {
            // 进入一段新的连续 1，计数一次并跳过整段
            ans = ans + 1
            while (i < n && s[i] != t[i]) {
                i = i + 1
            }
        } else {
            i = i + 1
        }
    }
    println(ans)
}
