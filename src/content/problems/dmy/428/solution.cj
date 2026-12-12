import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    var score: Int64 = 0
    var combo: Int64 = 0
    var mx: Int64 = 0
    for (i in 0..n) {
        let c = s[i]
        if (c == UInt8(0x50)) {
            score = score + 300 + combo
            combo = combo + 1
        } else if (c == UInt8(0x47)) {
            score = score + 100 + combo
            combo = combo + 1
        } else {
            combo = 0
        }
        if (combo > mx) {
            mx = combo
        }
    }
    println("${score} ${mx}")
}
