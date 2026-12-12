import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(first[0])
    let m = Int64.parse(first[1])
    let k = Int64.parse(first[2])
    // 用字节存网格，字符均为 ASCII（. - A-Z *）
    var grid = Array<Array<UInt8>>(n, { _ => Array<UInt8>(m, { _ => 0u8 }) })
    for (i in 0..n) {
        let bytes = reader.readln().getOrThrow().toArray()
        let row = grid[i]
        for (j in 0..m) {
            row[j] = bytes[j]
        }
    }
    let dot: UInt8 = 0x2Eu8   // '.'
    let dash: UInt8 = 0x2Du8  // '-'
    let star: UInt8 = 0x2Au8  // '*'
    // 逐列从下往上扫，pos 为下一个落点所在行
    for (j in 0..m) {
        var pos = n - 1
        var i = n - 1
        while (i >= 0) {
            let ch = grid[i][j]
            if (ch == dash) {
                pos = i - 1
            } else if (ch != dot) {
                // 箱子从第 i 行掉到第 pos 行
                let d = pos - i
                if (d > k) {
                    grid[pos][j] = star
                } else {
                    grid[pos][j] = ch
                }
                if (i != pos) {
                    grid[i][j] = dot
                }
                pos = pos - 1
            }
            i = i - 1
        }
    }
    for (i in 0..n) {
        println(String.fromUtf8(grid[i]))
    }
}
