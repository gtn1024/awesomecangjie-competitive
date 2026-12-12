import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let k = 2 * n
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    let nn = n
    let seen = Array<Bool>(nn + 1, { _ => false })
    let taken = Array<Bool>(nn + 1, { _ => false })
    let stk = Array<Int64>(k + 1, { _ => 0 })
    var sp: Int64 = 0
    var ans: Int64 = 0

    for (i in 0..k) {
        let x = a[i]
        if (!seen[x]) {
            seen[x] = true
            stk[sp] = x
            sp += 1
        } else {
            if (sp > 0 && stk[sp - 1] == x) {
                ans += 1
            }
            taken[x] = true
            while (sp > 0 && taken[stk[sp - 1]]) {
                sp -= 1
            }
        }
    }

    println(ans)
}
