import std.console.*
import std.convert.*

// 判断一个数是否为「近回文数」：
// 本身回文（m=0），或只修改一位能成回文（即十进制表示中对称位置不匹配的对数 m<=1）。
func isNearPal(x: Int64): Bool {
    var s = x.toString()
    var arr = s.toRuneArray()
    var n = arr.size
    var m = 0
    var half = n / 2
    var i = 0
    while (i < half) {
        if (arr[i] != arr[n - 1 - i]) {
            m = m + 1
        }
        i = i + 1
    }
    return m <= 1
}

main() {
    let reader = Console.stdIn
    let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let l = parts[0]
    let r = parts[1]
    var x = l
    while (x <= r) {
        if (isNearPal(x)) {
            println(x)
        }
        x = x + 1
    }
}
