---
oj: dmy
pid: '577'
title: '[R85C]商店'
difficulty: 普及
tags:
  - 贪心
  - 并查集
timeLimit: 1s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1 \le n \le 2 \times 10^5$，$1 \le k \le 10^9$，$1 \le a_i \le 10^9$。

## 思路

总支付金额 = 全部商品价格之和 − 免单商品的价格之和。总价固定，所以只需**最大化免单商品的价格之和**。

免单门槛只会从 $0$ 开始每次增加 $k$。设一件商品结算时恰好是第 $j$ 次免单（$j$ 从 $0$ 开始计数），此时门槛为 $jk$，它能免单当且仅当 $a_i \ge jk$。付费商品不影响门槛，把它们全部安排在免单商品之后结算即可（若有付费商品结算时也满足免单条件，只会让它也免单，答案不会更差）。

于是问题转化为一个经典的带期限调度模型：

- 有无穷多个槽位 $j = 0, 1, 2, \dots$，每个槽位至多分配一件商品；
- 商品 $i$ 只能分配到槽位 $j \le \lfloor a_i / k \rfloor$；
- 商品分配到槽位的收益为 $a_i$，求最大总收益。

可行分配构成一个拟阵，因此按价格**从大到小**贪心：对每件商品，把它分配到不超过其期限 $\lfloor a_i / k \rfloor$ 的**最大空闲槽位**；若没有空闲槽位则放弃（该商品付费）。把商品放在尽量靠后的槽位，能把靠前的槽位留给期限更小的商品，可以用交换论证证明该贪心最优。

槽位下标最大可达 $10^9$，不能开数组，用哈希表实现的并查集维护「不超过 $x$ 的最大空闲槽位」：`parent[s] = s - 1` 表示槽位 $s$ 已被占用，查找时沿指针跳到第一个空闲槽位并做路径压缩，均摊近似 $O(1)$。

最终答案为全部价格之和减去所有被分配商品的价格之和。

## 复杂度

排序 $O(n \log n)$，之后每件商品做一次并查集查找，均摊近似 $O(1)$。总复杂度 $O(n \log n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*
import std.sort.*
import std.collection.*

var parent = HashMap<Int64, Int64>()

func find(x: Int64): Int64 {
    var r = x
    while (parent.contains(r)) {
        r = parent[r]
    }
    var c = x
    while (parent.contains(c)) {
        let nxt = parent[c]
        parent[c] = r
        c = nxt
    }
    return r
}

main() {
    let reader = getStdIn()
    let first = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let k = first[1]
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var total: Int64 = 0
    for (x in a) {
        total += x
    }
    sort(a, descending: true)
    var saved: Int64 = 0
    for (x in a) {
        let d = x / k
        let s = find(d)
        if (s >= 0) {
            saved += x
            parent[s] = s - 1
        }
    }
    println(total - saved)
}
```

</details>
