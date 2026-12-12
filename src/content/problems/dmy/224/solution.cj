import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let nn = n

    var preMax = Array<Int64>(nn, { _ => 0 })
    var preMin = Array<Int64>(nn, { _ => 0 })
    var sufMax = Array<Int64>(nn + 1, { _ => 0 })
    var sufMin = Array<Int64>(nn + 1, { _ => 0 })

    var i = 0
    while (i < nn) {
        let v = a[i]
        if (i == 0) {
            preMax[i] = v
            preMin[i] = v
        } else {
            preMax[i] = if (v > preMax[i - 1]) { v } else { preMax[i - 1] }
            preMin[i] = if (v < preMin[i - 1]) { v } else { preMin[i - 1] }
        }
        i += 1
    }

    // sufMax[k] = max over a[k..nn-1]; sufMax[nn] = empty
    sufMax[nn] = Int64.Min
    sufMin[nn] = Int64.Max
    var j = nn - 1
    while (j >= 0) {
        let v = a[j]
        sufMax[j] = if (v > sufMax[j + 1]) { v } else { sufMax[j + 1] }
        sufMin[j] = if (v < sufMin[j + 1]) { v } else { sufMin[j + 1] }
        j -= 1
    }

    // no operation
    var ans = preMax[nn - 1] - preMin[nn - 1]

    // x = prefix length in 1..nn
    var x = Int64(1)
    while (x <= nn) {
        let curMax = preMax[x - 1] + x
        let curMin = preMin[x - 1] + x
        var gMax = curMax
        var gMin = curMin
        if (x < nn) {
            if (sufMax[x] > gMax) {
                gMax = sufMax[x]
            }
            if (sufMin[x] < gMin) {
                gMin = sufMin[x]
            }
        }
        let diff = gMax - gMin
        if (diff < ans) {
            ans = diff
        }
        x += 1
    }

    println(ans)
}
