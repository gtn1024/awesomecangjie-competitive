import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line1 = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let name1 = line1[0]
    let x1 = Int64.parse(line1[1])
    let y1 = Int64.parse(line1[2])
    let line2 = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let name2 = line2[0]
    let x2 = Int64.parse(line2[1])
    let y2 = Int64.parse(line2[2])

    // 排名规则：解题数量多的靠前；相同时罚时少的靠前
    var winner: String = name1
    if (x1 > x2) {
        winner = name1
    } else if (x1 < x2) {
        winner = name2
    } else {
        if (y1 < y2) {
            winner = name1
        } else {
            winner = name2
        }
    }
    println(winner)
}
