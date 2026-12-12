import std.env.*

main() {
    let reader = getStdIn()
    let s = reader.readln().getOrThrow()
    for (ch in s) {
        if (ch >= 48u8 && ch <= 57u8) {
            let r = Rune(UInt32(ch))
            print(r)
            print(r)
            print(r)
        } else if ((ch >= 65u8 && ch <= 90u8) || (ch >= 97u8 && ch <= 122u8)) {
            let r = Rune(UInt32(ch))
            print(r)
            print(r)
        }
    }
    println()
}
