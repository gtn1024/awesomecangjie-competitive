import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let n = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..n) {
        let s = reader.readln().getOrThrow()
        let bytes = Array<UInt8>(s.size, { i: Int64 =>
            let ch = s[i]
            if (ch >= 0x30u8 && ch <= 0x39u8) {
                // '0'=48, '9'=57: digit x -> 'A' + (x), since '0'->'A', so 'A'(65) + (ch - 48)
                0x41u8 + (ch - 0x30u8)
            } else {
                ch
            }
        })
        println(String.fromUtf8(bytes))
    }
}
