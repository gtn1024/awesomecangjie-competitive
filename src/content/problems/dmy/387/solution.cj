import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
    let n = line[0]
    let q = line[1]
    var pos = line[2]
    var dir = 1 // 1 = right, -1 = left
    var state = 1 // 1 = toggle, 2 = idle

    // Difference array of size n+2, 1-indexed.
    let nn = n
    var diff = Array<Int64>(nn + 2, { _ => 0 })

    var i = 0
    while (i < q) {
        i += 1
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
        let op = parts[0]
        if (op == 1) {
            let x = parts[1]
            if (state == 1) {
                // Determine actual steps to take.
                var steps = x
                if (dir == 1) {
                    let maxSteps = n - pos
                    if (steps > maxSteps) {
                        steps = maxSteps
                    }
                    if (steps > 0) {
                        // Toggle positions [pos+1, pos+steps].
                        let l = pos + 1
                        let r = pos + steps
                        diff[l] += 1
                        diff[r + 1] -= 1
                        pos = r
                    }
                } else {
                    let maxSteps = pos - 1
                    if (steps > maxSteps) {
                        steps = maxSteps
                    }
                    if (steps > 0) {
                        let l = pos - steps
                        let r = pos - 1
                        diff[l] += 1
                        diff[r + 1] -= 1
                        pos = l
                    }
                }
            } else {
                // state 2: just move, no toggling.
                if (dir == 1) {
                    var steps = x
                    let maxSteps = n - pos
                    if (steps > maxSteps) {
                        steps = maxSteps
                    }
                    pos += steps
                } else {
                    var steps = x
                    let maxSteps = pos - 1
                    if (steps > maxSteps) {
                        steps = maxSteps
                    }
                    pos -= steps
                }
            }
        } else if (op == 2) {
            dir = -dir
        } else {
            // op == 3
            if (state == 1) {
                state = 2
            } else {
                state = 1
            }
        }
    }

    // Prefix sum and output directly.
    var cur = 0
    var j = 1
    while (j <= n) {
        cur += diff[j]
        if ((cur % 2) != 0) {
            print('1')
        } else {
            print('0')
        }
        j += 1
    }
    println()
}
