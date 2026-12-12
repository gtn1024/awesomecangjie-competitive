import std.env.*
import std.convert.*

main(): Int64 {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    let runes = s.toRuneArray()
    let nn = n
    var cnt0 = 0
    for (r in runes) {
        if (r == r'0') {
            cnt0++
        }
    }
    let cnt1 = nn - cnt0
    let m = if (cnt0 > cnt1) { (cnt0 - cnt1) / 2 } else { (cnt1 - cnt0) / 2 }
    println(m)
    if (m == 0) {
        println("")
        return 0
    }
    var printed = 0
    if (cnt1 > cnt0) {
        // 1 多：把最靠左的 m 个 1 改成 0
        for (i in 0..nn) {
            if (printed == m) {
                break
            }
            if (runes[i] == r'1') {
                if (printed > 0) {
                    print(" ")
                }
                print(i + 1)
                printed++
            }
        }
    } else {
        // 0 多：把最靠右的 m 个 0 改成 1
        var zerosLeft = cnt0
        for (i in 0..nn) {
            if (runes[i] == r'0') {
                if (zerosLeft <= m) {
                    if (printed > 0) {
                        print(" ")
                    }
                    print(i + 1)
                    printed++
                }
                zerosLeft--
            }
        }
    }
    println()
    return 0
}
