import std.env.*
import std.convert.*

main() {
    let line = getStdIn().readln().getOrThrow().split(" ", removeEmpty: true)
    let h = Int64.parse(line[0])
    let w = Int64.parse(line[1])
    let k = Int64.parse(line[2])
    var g = Array<Array<UInt8>>(h, { _ => Array<UInt8>(w, { _ => 0 }) })
    for (i in 0..h) {
        let s = getStdIn().readln().getOrThrow()
        for (j in 0..w) {
            g[i][j] = s[j]
        }
    }
    var ans: Int64 = 0
    for (i in 0..(h - k + 1)) {
        for (j in 0..(w - k + 1)) {
            var ok = true
            for (a in 0..k) {
                for (b in (a + 1)..k) {
                    if (g[i + a][j + b] != g[i + b][j + a]) {
                        ok = false
                    }
                }
            }
            if (ok) {
                ans += 1
            }
        }
    }
    println(ans)
}
