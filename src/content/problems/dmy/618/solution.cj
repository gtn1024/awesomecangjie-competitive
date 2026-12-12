import std.convert.*

main() {
    let n = Int64.parse(readln())
    let sb = StringBuilder()
    for (i in 0..n) {
        if (i % 3 == 0) {
            sb.append(".")
        } else {
            sb.append("*")
        }
    }
    println(sb.toString())
}
