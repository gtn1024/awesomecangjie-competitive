import std.env.*
import std.convert.*

let reader = getStdIn()

func solve(): Unit {
    let arr = reader.readln().getOrThrow().split(" ")
    let n = Int64.parse(arr[0])
    let m = Int64.parse(arr[1])
    if ((n * m) % 2 == 0) {
        println("Yes")
    } else {
        println("No")
    }
}

main() {
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 1..=t) {
        solve()
    }
}
