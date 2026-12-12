import std.env.*
import std.convert.*

let md = Array<Int64>(12, { _ => 0 })

func solve(reader: ConsoleReader): Unit {
    let v = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let x = v[0]
    let m1 = v[1]
    let d1 = v[2]
    let m2 = v[3]
    let d2 = v[4]
    let target = Int64(212) + x
    var dayIndex = target / Int64(24)
    let hour = target % Int64(24)
    var month = Int64(1)
    var day = Int64(1)
    for (i in 0..12) {
        if (dayIndex < md[i]) {
            month = Int64(i) + Int64(1)
            day = dayIndex + Int64(1)
            break
        }
        dayIndex -= md[i]
    }
    var isOpen = true
    if (hour < Int64(6) || hour > Int64(18)) {
        isOpen = false
    }
    let cur = month * Int64(100) + day
    let startVal = m1 * Int64(100) + d1
    let endVal = m2 * Int64(100) + d2
    if (startVal <= cur && cur <= endVal) {
        isOpen = false
    }
    if (isOpen) {
        println("I love Shawarma")
    } else {
        println("Shawarma is the best food")
    }
}

main() {
    md[0] = Int64(31)
    md[1] = Int64(28)
    md[2] = Int64(31)
    md[3] = Int64(30)
    md[4] = Int64(31)
    md[5] = Int64(30)
    md[6] = Int64(31)
    md[7] = Int64(31)
    md[8] = Int64(30)
    md[9] = Int64(31)
    md[10] = Int64(30)
    md[11] = Int64(31)
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    var i = Int64(0)
    while (i < t) {
        solve(reader)
        i += Int64(1)
    }
}
