import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let q = first[1]
    let k = first[2]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    var base: Int64 = 1
    while (base < n) {
        base *= 2
    }
    let minimum = Array<Int64>(base * 2, { _ => 1000000001 })
    let maximum = Array<Int64>(base * 2, { _ => 0 })

    var i: Int64 = 0
    while (i < n) {
        minimum[base + i] = a[i]
        maximum[base + i] = a[i]
        i += 1
    }
    i = base - 1
    while (i > 0) {
        let left = i * 2
        let right = left + 1
        if (minimum[left] < minimum[right]) {
            minimum[i] = minimum[left]
        } else {
            minimum[i] = minimum[right]
        }
        if (maximum[left] > maximum[right]) {
            maximum[i] = maximum[left]
        } else {
            maximum[i] = maximum[right]
        }
        i -= 1
    }

    var query: Int64 = 0
    while (query < q) {
        let bounds = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        var left = base + bounds[0] - 1
        var right = base + bounds[1] - 1
        var currentMinimum: Int64 = 1000000001
        var currentMaximum: Int64 = 0
        while (left <= right) {
            if (left % 2 == 1) {
                if (minimum[left] < currentMinimum) {
                    currentMinimum = minimum[left]
                }
                if (maximum[left] > currentMaximum) {
                    currentMaximum = maximum[left]
                }
                left += 1
            }
            if (right % 2 == 0) {
                if (minimum[right] < currentMinimum) {
                    currentMinimum = minimum[right]
                }
                if (maximum[right] > currentMaximum) {
                    currentMaximum = maximum[right]
                }
                right -= 1
            }
            left /= 2
            right /= 2
        }
        if (currentMaximum - currentMinimum <= k) {
            println("Yes")
        } else {
            println("No")
        }
        query += 1
    }
}
