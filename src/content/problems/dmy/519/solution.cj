import std.env.*
import std.convert.*

main() {
    let x = Int64.parse(getStdIn().readln().getOrThrow())
    if (x >= 50) {
        println("Hotpot")
    } else if (x >= 20) {
        println("BraisedPorkRice")
    } else if (x >= 1) {
        println("Rice")
    } else {
        println("Water")
    }
}
