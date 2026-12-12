import std.convert.*
import std.env.*

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let n = first[0]
    let q = first[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // 阶段 1：数组中既有奇数又有偶数。
    // 此时加偶数 x 不改变奇偶性：奇桶加 addOdd，偶桶加 addEven。
    var addOdd = Int64(0)
    var addEven = Int64(0)
    var unified = false   // 是否已进入「单一奇偶性」阶段
    var uniAdd = Int64(0) // 单一奇偶性阶段累计加量
    var uniParity = 0     // 单一奇偶性阶段：统一后的奇偶性，1=奇 0=偶（基于真实值）

    var i = 0
    while (i < q) {
        let line = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
        let op = line[0]
        let x = line[1]
        if (unified) {
            // uniParity 是统一阶段开始时（即上一条操作处理完）的真实奇偶性
            // 这一条 x 后的真实奇偶性 = (uniParity + uniAdd) 奇偶
            let curParity = ((uniParity + uniAdd) % Int64(2) + Int64(2)) % Int64(2)
            if (op == Int64(1)) {
                // 给当前奇数加 x
                if (curParity == Int64(1)) {
                    uniAdd += x
                }
                // 否则无当前奇数，不操作
            } else {
                // op == 2：给当前偶数加 x
                if (curParity == Int64(0)) {
                    uniAdd += x
                }
            }
        } else {
            if (x % Int64(2) == Int64(0)) {
                // 偶数 x：奇偶性不变
                if (op == Int64(1)) {
                    addOdd += x
                } else {
                    addEven += x
                }
            } else {
                // 奇数 x：奇偶性会完全翻转成单一奇偶性
                // 先结算旧累加器到每个元素（用新值判断后续）
                if (op == Int64(1)) {
                    // 给当前奇数加 x：奇数变偶数，偶数不变 -> 全是偶数
                    for (k in 0..n) {
                        let base = a[k]
                        let cur = if (base % Int64(2) != Int64(0)) { base + addOdd + x } else { base + addEven }
                        a[k] = cur
                    }
                    addOdd = Int64(0)
                    addEven = Int64(0)
                    unified = true
                    uniAdd = Int64(0)
                    uniParity = 0 // 全是偶数
                } else {
                    // op == 2：给当前偶数加 x：偶数变奇数，奇数不变 -> 全是奇数
                    for (k in 0..n) {
                        let base = a[k]
                        let cur = if (base % Int64(2) == Int64(0)) { base + addEven + x } else { base + addOdd }
                        a[k] = cur
                    }
                    addOdd = Int64(0)
                    addEven = Int64(0)
                    unified = true
                    uniAdd = Int64(0)
                    uniParity = 1 // 全是奇数
                }
            }
        }
        i++
    }

    // 输出
    if (unified) {
        // 所有元素值 = a[k] + uniAdd
        for (k in 0..n) {
            if (k > 0) {
                print(" ")
            }
            print(a[k] + uniAdd)
        }
        println()
    } else {
        // 两桶分别结算
        for (k in 0..n) {
            if (k > 0) {
                print(" ")
            }
            let v = if (a[k] % Int64(2) != Int64(0)) { a[k] + addOdd } else { a[k] + addEven }
            print(v)
        }
        println()
    }
}
