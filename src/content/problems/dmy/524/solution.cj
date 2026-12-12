import std.env.*

main() {
    let reader = getStdIn()
    let target = reader.readln().getOrThrow().toRuneArray()[0]
    let rows = ["qwertyuiop", "asdfghjkl", "zxcvbnm"]
    var curR = 0
    var curC = 0
    for (i in 0..3) {
        let ra = rows[i].toRuneArray()
        for (j in 0..ra.size) {
            if (ra[j] == target) {
                curR = i
                curC = j
            }
        }
    }
    let sb = StringBuilder()
    var rr = curR - 1
    if (rr < 0) {
        rr = 0
    }
    while (rr <= curR + 1 && rr <= 2) {
        let ra = rows[rr].toRuneArray()
        var cc = curC - 1
        if (cc < 0) {
            cc = 0
        }
        while (cc <= curC + 1 && cc < ra.size) {
            if (rr != curR || cc != curC) {
                sb.append(ra[cc])
            }
            cc += 1
        }
        rr += 1
    }
    println(sb.toString())
}
