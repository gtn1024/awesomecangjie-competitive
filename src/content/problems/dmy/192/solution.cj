import std.console.*
import std.convert.*

main() {
    let reader = Console.stdIn
    let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let (l1, r1, l2, r2) = (parts[0], parts[1], parts[2], parts[3])
    let len1 = r1 - l1 + 1
    let len2 = r2 - l2 + 1
    let hi = if (r1 < r2) { r1 } else { r2 }
    let lo = if (l1 > l2) { l1 } else { l2 }
    var overlap = hi - lo + 1
    if (overlap < 0) {
        overlap = 0
    }
    let ans = len1 + len2 - overlap
    println(ans)
}
