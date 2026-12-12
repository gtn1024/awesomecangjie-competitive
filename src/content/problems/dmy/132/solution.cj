import std.env.*
import std.convert.*
import std.collection.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let nn = n
    var grid = Array<Array<Int64>>(nn, { _ => Array<Int64>(nn, { _ => 0 }) })
    for (i in 0..nn) {
        let row = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        for (j in 0..nn) {
            grid[i][j] = row[j]
        }
    }
    // 行线索
    for (i in 0..nn) {
        let segs = ArrayList<Int64>()
        var run = Int64(0)
        for (j in 0..nn) {
            if (grid[i][j] == 1) {
                run += 1
            } else {
                if (run > 0) {
                    segs.add(run)
                    run = 0
                }
            }
        }
        if (run > 0) {
            segs.add(run)
        }
        print(segs.size)
        for (s in segs) {
            print(" ${s}")
        }
        println()
    }
    // 列线索
    for (j in 0..nn) {
        let segs = ArrayList<Int64>()
        var run = Int64(0)
        for (i in 0..nn) {
            if (grid[i][j] == 1) {
                run += 1
            } else {
                if (run > 0) {
                    segs.add(run)
                    run = 0
                }
            }
        }
        if (run > 0) {
            segs.add(run)
        }
        print(segs.size)
        for (s in segs) {
            print(" ${s}")
        }
        println()
    }
}
