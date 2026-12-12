import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    var n = parts[0]
    let k = parts[1]

    // 等级从 1 开始，经验为 0
    var x: Int64 = 1
    var y: Int64 = 0

    // 批量模拟：在 x 级 0 经验时，刷 k*x 道题正好升一级
    while (n > 0) {
        let need = k * x   // 升到下一级所需的题数
        if (n >= need) {
            n -= need
            x += 1
        } else {
            y += n * x
            n = 0
        }
    }

    println("${x} ${y}")
}
