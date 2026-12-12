import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let n = Int64.parse(line[0])
        let m = Int64.parse(line[1])
        let s = reader.readln().getOrThrow()
        // s 仅含数字与 '+'，均为 ASCII，故按字节遍历即可；字符数 == 字节数
        var idx: Int64 = 0
        var ok = true
        for (c in s) {
            let cb = Int64(c)
            if (idx == n) {
                if (cb != 43) {  // '+'
                    ok = false
                }
            } else {
                if (cb < 48 || cb > 57) {  // '0'..'9'
                    ok = false
                }
            }
            idx += 1
        }
        if (idx != n + m + 1) {
            ok = false
        }
        if (ok) {
            println("Yes")
        } else {
            println("No")
        }
    }
}
