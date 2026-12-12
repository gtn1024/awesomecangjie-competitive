import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let t = Int64.parse(reader.readln().getOrThrow())
    for (_ in 0..t) {
        let n = Int64.parse(reader.readln().getOrThrow())
        let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        var state = 0
        for (x in a) {
            let odd = (x % 2 != 0)
            match (state) {
                case 0 => if (odd) { state = 1 }
                case 1 => if (!odd) { state = 2 }
                case 2 => if (!odd) { state = 3 }
                case 3 => if (odd) { state = 4 }
                case _ => ()
            }
        }
        if (state == 4) {
            println("Yes")
        } else {
            println("No")
        }
    }
}
