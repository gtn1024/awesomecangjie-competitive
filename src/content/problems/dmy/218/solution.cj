import std.convert.*
import std.env.*
import std.collection.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())

    // 用 HashMap 把画按挂钩 a_i 分组（值是 ArrayList<Int64>），存 (c_i - b_i)
    // 与 n+1 大小数组等价，但挂钩编号在 1..n，用 ArrayList 数组更省事且够快。
    let nbuckets = n
    var buckets = Array<ArrayList<Int64>>(nbuckets, { _ => ArrayList<Int64>() })

    var totalC: Int64 = 0
    for (_ in 0..n) {
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true)
        let a = Int64.parse(parts[0])
        let b = Int64.parse(parts[1])
        let c = Int64.parse(parts[2])
        totalC += c
        // 该画若留在原挂钩，相比移走可节省 (c - b)
        buckets[a - 1].add(c - b)
    }

    var saved: Int64 = 0
    var i = 0
    while (i < nbuckets) {
        let lst = buckets[i]
        if (lst.size > 0) {
            // 该挂钩非空，恰好留一幅；选能节省最多的那幅
            var best: Int64 = lst[0]
            var j = 1
            let sz = lst.size
            while (j < sz) {
                let v = lst[j]
                if (v > best) {
                    best = v
                }
                j += 1
            }
            saved += best
        }
        i += 1
    }

    println("${totalC - saved}")
}
