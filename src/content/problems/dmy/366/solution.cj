import std.env.*

main() {
    let s = getStdIn().readln().getOrThrow()
    println(if (s.contains("WA")) { "NO" } else { "YES" })
}
