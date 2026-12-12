import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let m = head[1]
    let s = reader.readln().getOrThrow()
    let b = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    // 位置从 1 开始，转成从 0 开始的字节下标；S 全为大写字母，按字节取即可
    for (i in 0..m) {
        print(Rune(UInt32(s[b[i] - 1])))
    }
    println("")
}
