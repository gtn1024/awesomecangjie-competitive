import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let line1 = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = line1[0]
    let w = line1[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    var bestS = a[0] + a[1]
    var bestErr = bestS - w
    if (bestErr < 0) {
        bestErr = -bestErr
    }
    for (i in 0..n) {
        for (j in (i + 1)..n) {
            let s = a[i] + a[j]
            var err = s - w
            if (err < 0) {
                err = -err
            }
            if (err < bestErr || (err == bestErr && s < bestS)) {
                bestErr = err
                bestS = s
            }
        }
    }
    println(bestS)
}
