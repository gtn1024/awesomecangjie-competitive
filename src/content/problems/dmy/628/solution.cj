import std.env.*

main() {
    let s = getStdIn().readToEnd().getOrThrow().trimAscii()
    var odd: Int64 = 0
    var even: Int64 = 0
    var i = 0
    while (i < s.size) {
        let d = Int64(s[i]) - 48
        if (i % 2 == 0) {
            odd += d
        } else {
            even += d
        }
        i += 1
    }
    println(odd - even)
}
