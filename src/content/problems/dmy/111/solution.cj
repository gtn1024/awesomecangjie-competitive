import std.convert.*
import std.collection.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    let list = ArrayList<UInt8>()
    for (b in s) {
        list.add(b)
    }
    let Q = Int64.parse(reader.readln().getOrThrow())
    var q = Q
    while (q > 0) {
        q = q - 1
        let line = reader.readln().getOrThrow()
        let parts = line.split(" ", removeEmpty: true)
        let x = Int64.parse(parts[0])
        let c = parts[1][0]   // UInt8 byte of the char
        // find the x-th occurrence of c (1-indexed) from left
        var cnt = Int64(0)
        var pos = Int64(-1)
        var i = Int64(0)
        while (i < Int64(list.size)) {
            if (list[i] == c) {
                cnt = cnt + 1
                if (cnt == x) {
                    pos = i
                    break
                }
            }
            i = i + 1
        }
        if (pos >= 0) {
            let ch = list[pos]
            list.remove(at: pos)
            list.add(ch, at: 0)
        }
    }
    let arr = Array<UInt8>(list.size, { i: Int64 => list[i] })
    let result = String.fromUtf8(arr)
    println(result)
}
