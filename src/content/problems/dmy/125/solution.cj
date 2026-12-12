import std.convert.*
import std.env.*
import std.collection.*

main() {
    let reader = getStdIn()
    let header = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = header[0]
    let k = header[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // 初始存活：1..2^n 全部选手的编号
    var alive = ArrayList<Int64>()
    for (i in 0..a.size) {
        alive.add(i + 1)
    }

    // 进行 k-1 轮淘汰，剩下的就是参与第 k 轮比赛的选手
    var round = 1
    while (round < k) {
        var nextRound = ArrayList<Int64>(alive.size / 2)
        var idx = 0
        while (idx + 1 < alive.size) {
            let p1 = alive[idx]
            let p2 = alive[idx + 1]
            // 编号从 1 开始，a 下标从 0 开始
            let v1 = a[Int64(p1) - 1]
            let v2 = a[Int64(p2) - 1]
            if (v1 > v2) {
                nextRound.add(p1)
            } else {
                nextRound.add(p2)
            }
            idx = idx + 2
        }
        alive = nextRound
        round = round + 1
    }

    // 输出人数
    println(alive.size)
    // 输出编号（升序，本身已升序）
    for (i in 0..alive.size) {
        if (i > 0) {
            print(" ")
        }
        print(alive[i])
    }
    println()
}
