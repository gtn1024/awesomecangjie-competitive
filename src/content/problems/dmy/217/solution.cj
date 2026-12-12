import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = Array<Array<Int64>>(n, { _ =>
        reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    })
    var ans: Int64 = 0
    for (i in 0..n) {
        for (j in 0..n) {
            let v0 = a[i][j]
            // 水平：向右 (i, j) (i, j+1) (i, j+2)
            if (j + 2 < n) {
                let p = v0 * a[i][j + 1] * a[i][j + 2]
                if (p > ans) {
                    ans = p
                }
            }
            // 竖直：向下 (i, j) (i+1, j) (i+2, j)
            if (i + 2 < n) {
                let p = v0 * a[i + 1][j] * a[i + 2][j]
                if (p > ans) {
                    ans = p
                }
            }
            // 左上到右下对角线：(i, j) (i+1, j+1) (i+2, j+2)
            if (i + 2 < n && j + 2 < n) {
                let p = v0 * a[i + 1][j + 1] * a[i + 2][j + 2]
                if (p > ans) {
                    ans = p
                }
            }
            // 右上到左下对角线：(i, j) (i+1, j-1) (i+2, j-2)
            if (i + 2 < n && j - 2 >= 0) {
                let p = v0 * a[i + 1][j - 1] * a[i + 2][j - 2]
                if (p > ans) {
                    ans = p
                }
            }
        }
    }
    println(ans)
}
