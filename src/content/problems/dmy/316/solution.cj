import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let m = first[1]
    // 读入矩阵，按字节存储
    var grid = Array<Array<UInt8>>(n, { _ => Array<UInt8>(m, { _ => UInt8(0) }) })
    for (i in 0..n) {
        let line = reader.readln().getOrThrow()
        let bytes = line.toArray()
        for (j in 0..m) {
            grid[i][j] = bytes[j]
        }
    }
    // 对每一列：统计 '#' 个数，从下往上填 '#'
    let hash: UInt8 = UInt8(35)   // '#'
    let dot: UInt8 = UInt8(46)    // '.'
    for (j in 0..m) {
        var cnt = 0
        for (i in 0..n) {
            if (grid[i][j] == hash) {
                cnt += 1
            }
        }
        // 前 n-cnt 行填 '.', 后 cnt 行填 '#'
        for (i in 0..n) {
            if (i < n - cnt) {
                grid[i][j] = dot
            } else {
                grid[i][j] = hash
            }
        }
    }
    // 输出
    for (i in 0..n) {
        for (j in 0..m) {
            print(Rune(UInt32(grid[i][j])))
        }
        println()
    }
}
