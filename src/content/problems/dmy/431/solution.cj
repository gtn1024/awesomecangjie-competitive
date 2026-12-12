import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow().split(" ", removeEmpty: true)[0])
    let s = reader.readln().getOrThrow()
    var ans: Int64 = 0
    let pos = Array<Int64>(256, { _ => -1 })
    let nn = n
    for (i in 0..nn) {
        for (k in 0..256) {
            pos[k] = -1
        }
        var now: Int64 = -1
        var j = i
        while (j < nn) {
            let c = s[j]
            let p = pos[Int64(c)]
            if (p >= 0) {
                if (now + 1 < p - i) {
                    now = now + 1
                } else {
                    now = p - i
                }
            } else {
                now = now + 1
                pos[Int64(c)] = j
            }
            ans += now
            j += 1
        }
    }
    println(ans)
}
