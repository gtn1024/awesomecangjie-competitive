import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    reader.readln().getOrThrow()
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    var maxOdd: Int64 = -1
    var minOdd: Int64 = -1
    var maxEven: Int64 = -1
    var minEven: Int64 = -1
    var hasOdd = false
    var hasEven = false
    for (v in a) {
        if (v % 2 == 0) {
            if (!hasEven || v > maxEven) {
                maxEven = v
            }
            if (!hasEven || v < minEven) {
                minEven = v
            }
            hasEven = true
        } else {
            if (!hasOdd || v > maxOdd) {
                maxOdd = v
            }
            if (!hasOdd || v < minOdd) {
                minOdd = v
            }
            hasOdd = true
        }
    }
    if (!hasOdd || !hasEven) {
        println(-1)
    } else {
        var ans = maxOdd - minEven
        let t = maxEven - minOdd
        if (t > ans) {
            ans = t
        }
        println(ans)
    }
}
