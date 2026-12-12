import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let A = line[0]
    let B = line[1]
    let T = line[2]
    let a1 = line[3]
    let a2 = line[4]
    let a3 = line[5]

    var ans: Int64 = 0
    if (T <= A) {
        ans = a1
    } else if (T <= B) {
        ans = a1 + (T - A) * a2
    } else {
        ans = a1 + (B - A) * a2 + (T - B) * a3
    }
    println(ans)
}
