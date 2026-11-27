---
oj: dmy
pid: '578'
title: '[R85D]无懈可击'
difficulty: 提高
tags:
  - 模拟
  - 链表
timeLimit: 1s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\le n\le 2\times10^5$。若第 $i$ 张牌的格式为 `1 x`，则 $1\le x\le10^9$。若格式为 `2 j`，则 $1\le j<i$。整份记录中，每张牌至多被一张「无懈可击」指向。

## 思路

把「无懈可击」指向关系看成有向边：第 $i$ 张「无懈可击」指向第 $j$ 张牌，就加一条边 $i\to j$。由于每张牌至多被一张「无懈可击」指向（入度 $\le 1$），且 $j<i$（边只能指向过去，无环），整张图是若干条互不相交的**链**。每条链有一个「链尾」——没有被任何「无懈可击」指向的那张牌。

根据判定规则：没有「无懈可击」指向的牌有效；否则它有效当且仅当指向它的那张牌无效。沿链从链尾往回看，有效性交替出现，即一张牌有效 **当且仅当它到链尾的距离为偶数**（链尾距离为 $0$）。

关键观察：新增一张牌时链如何变化。

- 新增伤害锦囊：它没被任何人指向，自成一条长度为 $1$ 的新链，直接有效。
- 新增「无懈可击」$i$ 指向 $j$：因为 $j$ 之前没有被任何「无懈可击」指向（入度至多为 $1$），$j$ 一定是某条链的链尾。于是 $i$ 接在 $j$ 后面成为新链尾，这条链上所有牌到链尾的距离都加 $1$，有效性全部翻转；链之外的牌不受影响。

因此对每条链维护两个值：$\textit{sumEven}$（到链尾距离为偶数的伤害锦囊伤害之和，即当前有效的伤害和）与 $\textit{sumOdd}$（距离为奇数的伤害之和）。新增「无懈可击」时，链尾后移一格，所有距离加 $1$，奇偶互换，只需交换 $\textit{sumEven}$ 与 $\textit{sumOdd}$（新加入的「无懈可击」伤害为 $0$，不影响和），$O(1)$ 完成整条链的翻转。全局维护所有链 $\textit{sumEven}$ 之和 $\textit{total}$，每次操作后用旧 $\textit{sumEven}$ 与新 $\textit{sumEven}$ 的差修正 $\textit{total}$，输出即可。

## 复杂度

每次操作 $O(1)$，总时间复杂度 $O(n)$，空间复杂度 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*

var gdata = Array<Byte>(0, { _ => 0 })
var gpos: Int64 = 0

func nextInt(): Int64 {
    while (gpos < gdata.size && Int64(gdata[gpos]) <= 32) {
        gpos += 1
    }
    var x: Int64 = 0
    while (gpos < gdata.size && Int64(gdata[gpos]) > 32) {
        x = x * 10 + Int64(gdata[gpos]) - 48
        gpos += 1
    }
    return x
}

main() {
    gdata = getStdIn().readToEnd().getOrThrow().toArray()
    let n = nextInt()
    let sumEven = Array<Int64>(n + 1, { _ => 0 })
    let sumOdd = Array<Int64>(n + 1, { _ => 0 })
    let chainOf = Array<Int64>(n + 1, { _ => 0 })
    var total: Int64 = 0
    for (i in 1..=n) {
        let t = nextInt()
        let v = nextInt()
        if (t == 1) {
            chainOf[i] = i
            sumEven[i] = v
            total += v
        } else {
            let c = chainOf[v]
            chainOf[i] = c
            let tmp = sumEven[c]
            sumEven[c] = sumOdd[c]
            sumOdd[c] = tmp
            total = total - tmp + sumEven[c]
        }
        println(total)
    }
}
```

</details>
