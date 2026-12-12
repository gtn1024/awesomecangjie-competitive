import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let head = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = head[0]
    let m = head[1]
    let y = head[2]
    let z = head[3]
    let apiadu = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    var best = Int64.Min
    var i = 0
    while (i < n) {
        let opp = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        var score = 0
        var j = 0
        while (j < m) {
            let a = apiadu[j]
            let b = opp[j]
            let diff = (b - a + 3) % 3
            if (diff == 1) {
                score += y
            } else if (diff == 2) {
                score -= z
            }
            j++
        }
        if (score > best) {
            best = score
        }
        i++
    }
    println(best)
}
