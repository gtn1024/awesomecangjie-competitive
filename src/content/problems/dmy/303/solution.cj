import std.convert.*
import std.env.*

func solve(reader: ConsoleReader): Unit {
    let s = reader.readln().getOrThrow()
    let parts = s.split(":")
    let hh = Int64.parse(parts[0])
    let mm = Int64.parse(parts[1])
    let t = hh * 60 + mm
    var nt = (t / 15 + 1) * 15
    var nh = Int64(0)
    var nm = Int64(0)
    if (nt >= 1440) {
        nh = Int64(0)
        nm = Int64(0)
    } else {
        nh = nt / 60
        nm = nt % 60
    }
    let sh = if (nh < 10) { "0" + nh.toString() } else { nh.toString() }
    let sm = if (nm < 10) { "0" + nm.toString() } else { nm.toString() }
    println("${sh}:${sm}")
}

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    var i = Int64(0)
    while (i < t) {
        solve(reader)
        i++
    }
}
