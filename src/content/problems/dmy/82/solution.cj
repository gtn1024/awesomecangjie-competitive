import std.convert.*
import std.env.*
import std.collection.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = first[0]
    let m = first[1]
    let q = first[2]

    // r[i] 表示现在位于第 i 行的同学初始时所在的行号；c[j] 同理表示列。
    // 行的交换与列的交换互相独立，分别用置换数组维护即可。
    let r = Array<UInt32>(n + 1, { i => UInt32(i) })
    let c = Array<UInt32>(m + 1, { i => UInt32(i) })

    var i = 0
    while (i < q) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
        let op = line[0]
        let x = line[1]
        let y = line[2]
        if (op == 1) {
            let t = r[x]
            r[x] = r[y]
            r[y] = t
        } else if (op == 2) {
            let t = c[x]
            c[x] = c[y]
            c[y] = t
        } else {
            let ans = (Int64(r[x]) - 1) * m + Int64(c[y])
            println(ans)
        }
        i = i + 1
    }
}
