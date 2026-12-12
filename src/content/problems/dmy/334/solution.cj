import std.env.*

main() {
    let reader = getStdIn()
    let s = reader.readln().getOrThrow()
    let n = s.size
    var hasLzm = false
    var hasTom = false
    if (n >= 3) {
        var i = 0
        while (i <= n - 3) {
            if (s[i] == UInt8(108) && s[i + 1] == UInt8(122) && s[i + 2] == UInt8(109)) {
                hasLzm = true
            } else if (s[i] == UInt8(116) && s[i + 1] == UInt8(111) && s[i + 2] == UInt8(109)) {
                hasTom = true
            }
            i += 1
        }
    }
    if (hasLzm && hasTom) {
        println("Yes")
    } else {
        println("No")
    }
}
