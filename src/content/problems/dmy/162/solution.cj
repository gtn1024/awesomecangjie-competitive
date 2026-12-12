import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let firstLine = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(firstLine[0])
    let m = Int64.parse(firstLine[1])

    let redR = Array<Bool>(n, { _ => false })
    let redC = Array<Bool>(m, { _ => false })
    let greenR = Array<Bool>(n, { _ => false })
    let greenC = Array<Bool>(m, { _ => false })
    let blueR = Array<Bool>(n, { _ => false })
    let blueC = Array<Bool>(m, { _ => false })

    // 红色阶段
    let qR = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..qR) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let op = parts[0]
        let k = Int64.parse(parts[1]) - 1
        if (op == "R") {
            redR[k] = true
        } else {
            redC[k] = true
        }
    }
    // 绿色阶段
    let qG = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..qG) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let op = parts[0]
        let k = Int64.parse(parts[1]) - 1
        if (op == "R") {
            greenR[k] = true
        } else {
            greenC[k] = true
        }
    }
    // 蓝色阶段
    let qB = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..qB) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let op = parts[0]
        let k = Int64.parse(parts[1]) - 1
        if (op == "R") {
            blueR[k] = true
        } else {
            blueC[k] = true
        }
    }

    for (i in 0..n) {
        for (j in 0..m) {
            var ch = "."
            if (redR[i] || redC[j]) {
                ch = "R"
            }
            if (greenR[i] || greenC[j]) {
                ch = "G"
            }
            if (blueR[i] || blueC[j]) {
                ch = "B"
            }
            print(ch)
        }
        println()
    }
}
