import std.convert.*
import std.env.*
import std.collection.*

main() {
    let reader = getStdIn()
    // 读取 n（题目固定格式，单整数）
    let _ = Int64.parse(reader.readln().getOrThrow())
    // 读取字符串 S，按字节遍历
    let s = reader.readln().getOrThrow()

    var upper = false
    let result = ArrayList<UInt8>()

    for (b in s) {
        if (b == 64u8) { // '@'
            upper = !upper
        } else if (b == 35u8) { // '#'
            if (result.size > 0) {
                result.remove(at: result.size - 1)
            }
        } else { // 小写字母 a..z
            if (upper) {
                result.add(b - 32u8)
            } else {
                result.add(b)
            }
        }
    }

    let arr = Array<UInt8>(result.size, { i: Int64 => result[i] })
    println(String.fromUtf8(arr))
}
