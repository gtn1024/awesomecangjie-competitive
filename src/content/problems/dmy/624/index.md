---
oj: dmy
pid: '624'
title: 字盘
difficulty: 提高
tags:
  - 组合计数
  - 字符串
timeLimit: 1s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，满足 $3\le n\le 2\times 10^5$，$s$ 仅由小写英文字母组成。

## 思路

一共 $\binom{n}{3}$ 个三元组，答案等于**不同结果串的数量**。按三元组 $(i,j,k)$ 上三个字母 $x,y,z$ 的相等关系分类：

- **三者全等**：操作后字符串不变，结果为 $s$。若这样的三元组存在（设共 $T$ 个），它们只贡献 $1$ 个不同串，需减去 $T-1$。
- **三者两两不同**：三个位置都改变，结果串的差异位置集合 $\Delta$ 恰好是 $\{i,j,k\}$，三元组可由结果唯一恢复，每个结果恰好被统计一次，无需修正。
- **恰好两者相等**：只有 $2$ 个位置改变，结果相当于**交换**某对位置 $(p,q)$（$s_p\ne s_q$）的值。同一个交换结果可能由多个三元组得到，需要扣除重复。

### 交换结果的重复计数

设交换对为 $(p,q)$，$s_p=a\ne b=s_q$。能得到该结果的三元组分三种模式：

- $x=y\ne z$（$i$ 自由）：要求存在 $i<p$ 且 $s_i=a$，共 $c_A=\operatorname{pre}_{p-1}(a)$ 个，其中 $\operatorname{pre}$ 为前缀出现次数；
- $y=z\ne x$（$j$ 自由）：要求存在 $j\in(p,q)$ 且 $s_j=b$，共 $c_B=\operatorname{pre}_{q-1}(b)-\operatorname{pre}_{p}(b)$ 个；
- $x=z\ne y$（$k$ 自由）：要求存在 $k>q$ 且 $s_k=a$，共 $c_C=\operatorname{suf}_{q+1}(a)$ 个。

三种模式的结果串完全相同（都是交换 $(p,q)$），所以对可达的交换对要减去 $c_A+c_B+c_C-1$。三种模式的 $c$ 之和可以 $O(26n)$ 扫一遍求出：

- $\sum c_A$：对每个 $p$，$c_A$ 乘上「$p$ 之后字母 $\ne s_p$ 的位置数」；
- $\sum c_C$：对每个 $q$，$\sum_{a\ne s_q}\operatorname{pre}_{q-1}(a)\cdot\operatorname{suf}_{q+1}(a)$；
- $\sum c_B$：对每个 $q$，$(q-1-\operatorname{pre}_{q-1}(b))\cdot\operatorname{pre}_{q-1}(b)-\sum_{p<q,\,s_p\ne b}\operatorname{pre}_{p}(b)$，其中后缀和用扫指针维护的 $wSum,vSum$ 数组 $O(1)$ 取得。

### 可达交换对数量

并非所有 $s_p\ne s_q$ 的对都可达。对 $(p,q)$ 不可达当且仅当三个条件同时成立：$p$ 是其字母的**首次**出现；$q$ 是 $p$ 之后 $s_q$ 这个字母的**首次**出现；$q$ 之后没有字母 $s_p$（即 $s_p$ 的末次出现 $\le q$）。首末出现位置只有 $26$ 个，对每个首现位置枚举另一字母的下一出现位置即可 $O(26^2)$ 统计不可达对数，用「不等字母对总数 $-$ 不可达对数」得到可达对数。

最终：

$$\text{ans}=\binom{n}{3}-[T\ge 1]\cdot(T-1)-(c_A+c_B+c_C\text{ 总和})+\text{可达对数}$$

## 复杂度

- 时间：$O(26n)$；
- 空间：$O(n)$（存字符串；计数数组为 $O(26)$）。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.convert.*
import std.env.*
import std.collection.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow()
    let b = s.toArray()

    var cnt = Array<Int64>(26, { _ => 0 })
    for (i in 0..n) {
        cnt[Int64(b[i]) - 97] += 1
    }

    var tEq: Int64 = 0
    for (a in 0..26) {
        let c = cnt[a]
        tEq += c * (c - 1) * (c - 2) / 6
    }

    // sweep over positions, pb[a] = occurrences of letter a before current position
    var pb = Array<Int64>(26, { _ => 0 })
    var wSum = Array<Int64>(26, { _ => 0 }) // wSum[a] = sum of pb[a] over all processed positions (inclusive)
    var vSum = Array<Int64>(26, { _ => 0 }) // vSum[a] = sum of pb[a] over processed positions with letter a
    var cA: Int64 = 0
    var cB: Int64 = 0
    var cC: Int64 = 0
    for (p in 0..n) {
        let c = Int64(b[p]) - 97
        // pattern x=y!=z: cA contribution
        cA += pb[c] * ((n - 1 - p) - (cnt[c] - pb[c] - 1))
        // pattern y=z!=x: cB contribution
        // mid count sum over pairs (p, q=current): (q - pb[c]) * pb[c] - (wSum[c] - vSum[c])
        cB += p * pb[c] - pb[c] * pb[c] - (wSum[c] - vSum[c])
        // pattern x=z!=y: cC contribution = sum over a!=c of pb[a]*(cnt[a]-pb[a])
        var tot: Int64 = 0
        for (a in 0..26) {
            tot += pb[a] * (cnt[a] - pb[a])
        }
        cC += tot - pb[c] * (cnt[c] - pb[c])
        // update sweeps
        for (a in 0..26) {
            wSum[a] += pb[a]
        }
        vSum[c] += pb[c]
        pb[c] += 1
    }

    // achievable swap pairs
    var first = Array<Int64>(26, { _ => -1 })
    var last = Array<Int64>(26, { _ => -1 })
    for (p in 0..n) {
        let c = Int64(b[p]) - 97
        if (first[c] < 0) {
            first[c] = p
        }
        last[c] = p
    }
    var totalUnequal = n * (n - 1) / 2
    for (a in 0..26) {
        totalUnequal -= cnt[a] * (cnt[a] - 1) / 2
    }
    // unachievable: p = first occurrence of its letter a, q = first occurrence of b after p, no a after q
    var posList = Array<ArrayList<Int64>>(26, { _ => ArrayList<Int64>() })
    for (p in 0..n) {
        posList[Int64(b[p]) - 97].add(p)
    }
    var unach: Int64 = 0
    for (a in 0..26) {
        if (first[a] < 0) {
            continue
        }
        for (bb in 0..26) {
            if (bb == a) {
                continue
            }
            let lst = posList[bb]
            for (t in 0..lst.size) {
                if (lst[t] > first[a]) {
                    if (last[a] <= lst[t]) {
                        unach += 1
                    }
                    break
                }
            }
        }
    }
    let achievable = totalUnequal - unach

    var ans = n * (n - 1) * (n - 2) / 6
    if (tEq > 0) {
        ans -= tEq - 1
    }
    ans -= cA + cB + cC
    ans += achievable
    println(ans)
}
```

</details>
