import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    let bs = Array<UInt8>(n, { i =>
        if (s[i] == UInt8(0x3F)) {
            UInt8(0x21)
        } else {
            s[i]
        }
    })
    println(String.fromUtf8(bs))
}
