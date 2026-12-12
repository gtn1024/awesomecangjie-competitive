import std.env.*

main() {
    let reader = getStdIn()
    let s = reader.readln().getOrThrow()
    let n = s.size
    for (i in 0..n) {
        if (i > 0) {
            print("^")
        }
        print("3")
    }
    println()
}
