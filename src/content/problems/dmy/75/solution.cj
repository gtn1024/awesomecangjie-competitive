import std.convert.*
import std.collection.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    let arr = s.toRuneArray()
    let stack = ArrayList<Rune>()
    var inStack = Array<Bool>(26, { _ => false })
    for (i in 0..n) {
        let ch = arr[i]
        let idx = Int64(UInt32(ch) - UInt32(r'a'))
        if (inStack[idx]) {
            while (true) {
                let top = stack.remove(at: stack.size - 1)
                let tidx = Int64(UInt32(top) - UInt32(r'a'))
                inStack[tidx] = false
                if (tidx == idx) {
                    break
                }
            }
        } else {
            stack.add(ch)
            inStack[idx] = true
        }
    }
    for (ch in stack) {
        print(ch)
    }
    println()
}
