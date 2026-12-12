import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    let bytes = s.toArray()
    for (i in 0..bytes.size) {
        if (bytes[i] == 44u8) { // ','
            bytes[i] = 46u8     // '.'
        }
    }
    println(String.fromUtf8(bytes))
}
