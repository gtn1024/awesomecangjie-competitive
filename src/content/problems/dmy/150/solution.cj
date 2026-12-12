import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let line = reader.readln().getOrThrow().split(" ", removeEmpty: true)
    let n = Int64.parse(line[0])
    let m = Int64.parse(line[1])
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })

    // 第一遍：统计每个同余类 r 的元素个数
    let mm = m
    let size = Array<Int64>(mm, { _ => 0 })
    var i: Int64 = 0
    while (i < n) {
        size[i % mm] = size[i % mm] + 1
        i++
    }

    // 前缀和 -> 每个桶在排序后数组的起始偏移，并复制一份做写入游标
    let offset = Array<Int64>(mm, { _ => 0 })
    var acc: Int64 = 0
    var r: Int64 = 0
    while (r < mm) {
        offset[r] = acc
        acc += size[r]
        r++
    }
    let cursor = Array<Int64>(mm, { j: Int64 => offset[j] })

    // 第二遍：把 a 按 r 放进排序后的位置，sorted[i] = a 重新排列后同余类相邻
    let sorted = Array<Int64>(n, { _ => 0 })
    i = 0
    while (i < n) {
        let rr = i % mm
        sorted[cursor[rr]] = a[i]
        cursor[rr] = cursor[rr] + 1
        i++
    }

    // 线性扫描 sorted，同 r 段内对 value 计数
    // cnt[v] 为当前段内值 v 的累计次数；段切换时回滚本段修改过的位置
    let MAXV = 1000001
    let cnt = Array<Int32>(MAXV, { _ => 0 })

    var ans: Int64 = 0
    r = 0
    while (r < mm) {
        var j = offset[r]
        let end = j + size[r]
        while (j < end) {
            let v = sorted[j]
            ans += Int64(cnt[v])
            cnt[v] = cnt[v] + 1
            j++
        }
        // 段结束：回滚本段修改过的 cnt（只重置用过的位置）
        j = offset[r]
        while (j < end) {
            cnt[sorted[j]] = 0
            j++
        }
        r++
    }

    println(ans)
}
