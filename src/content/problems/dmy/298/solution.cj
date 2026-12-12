import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    // 读入矩阵 a：n 行，每行 n 个整数
    var a = Array<Array<Int64>>(nn, { _ =>
        reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    })
    // 读入矩阵 b：n 行，每行 n 个整数
    var b = Array<Array<Int64>>(nn, { _ =>
        reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    })
    // 矩阵乘法 c = a * b
    for (i in 0..nn) {
        for (l in 0..nn) {
            var sum: Int64 = 0
            for (j in 0..nn) {
                sum += a[i][j] * b[j][l]
            }
            print(sum)
            if (l + 1 < nn) {
                print(" ")
            }
        }
        println()
    }
}
