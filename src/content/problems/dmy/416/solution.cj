import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let dn = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let dirs = "NESW"
    var idx: Int64 = 0
    if (dn[0] == "E") {
        idx = 1
    } else if (dn[0] == "S") {
        idx = 2
    } else if (dn[0] == "W") {
        idx = 3
    }
    let n = Int64.parse(dn[1])
    let s = reader.readln().getOrThrow()
    for (i in 0..n) {
        if (s[i] == UInt8(0x52)) {
            idx = (idx + 1) % 4
        } else {
            idx = (idx + 3) % 4
        }
        print(Rune(UInt32(dirs[idx])))
    }
    println()
}
