import std.env.*
import std.convert.*

main() {
    let n = Int64.parse(getStdIn().readln().getOrThrow())
    let s = getStdIn().readln().getOrThrow().toRuneArray()
    let last = Array<Int64>(26, { _ => -1 })
    for (i in 0..n) {
        let k = Int64(UInt32(s[i])) - Int64(UInt32(r'a'))
        last[k] = i + 1
    }
    let sb = StringBuilder()
    for (j in 0..26) {
        if (j > 0) {
            sb.append(" ")
        }
        sb.append(last[j])
    }
    println(sb.toString())
}
