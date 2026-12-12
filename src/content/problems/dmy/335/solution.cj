import std.env.*

main(): Int64 {
    let reader = getStdIn()
    let s = reader.readln().getOrThrow()
    if (s.size != 8) {
        println("No")
        return 0
    }
    // s[0], s[1] in 'A'..'G' (65..71)
    if (s[0] < UInt8(65) || s[0] > UInt8(71) || s[1] < UInt8(65) || s[1] > UInt8(71)) {
        println("No")
        return 0
    }
    // s[2..6] digits '0'..'9' (48..57)
    var i = 2
    while (i <= 6) {
        if (s[i] < UInt8(48) || s[i] > UInt8(57)) {
            println("No")
            return 0
        }
        i += 1
    }
    // s[7] digit or 'X' (88)
    let last = s[7]
    if ((last >= UInt8(48) && last <= UInt8(57)) || last == UInt8(88)) {
        println("Yes")
    } else {
        println("No")
    }
    return 0
}
