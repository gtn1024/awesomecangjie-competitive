---
oj: dmy
pid: '601'
title: 祭坛上的双色石
difficulty: 普及−
tags:
  - 贪心
  - 枚举
---

> 数据规模：$2 \le N \le 2 \times 10^5$，$|S| = N$，$S$ 只包含 `R` 和 `W`。

## 思路

目标形态一定是「前 $k$ 块全红、后 $N-k$ 块全白」，其中 $k$ 从 $0$ 到 $N$（$k=0$ 即全白，$k=N$ 即全红）。枚举 $k$，对每个 $k$ 求最少操作次数，取最小值即可。

固定 $k$ 时，设：

- $a$ 为前 $k$ 块中白石的数量（放错了位置的白石）；
- $b$ 为后 $N-k$ 块中红石的数量（放错了位置的红石）。

一次交换可以把一块错位的白石和一块错位的红石同时换对，最多能配对 $\min(a, b)$ 次。配对用完后，剩下的 $|a-b|$ 块石头无论怎么交换都放不对，只能逐块变色，每块一次操作。所以固定 $k$ 的最少操作次数为

$$\min(a, b) + |a - b| = \max(a, b).$$

从左到右扫一遍字符串，维护前 $k$ 块中 `W` 的数量，即可 $O(1)$ 算出每个 $k$ 对应的 $a$ 和 $b$，全程 $O(N)$。

## 复杂度

- 时间复杂度：$O(N)$。
- 空间复杂度：$O(N)$（读入字符串）。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let s = reader.readln().getOrThrow().toArray()
    var totalR: Int64 = 0
    for (i in 0..n) {
        if (s[i] == b'R') {
            totalR += 1
        }
    }
    var wPrefix: Int64 = 0
    var ans = totalR
    if (n - totalR < ans) {
        ans = n - totalR
    }
    for (k in 1..=n) {
        if (s[k - 1] == b'W') {
            wPrefix += 1
        }
        let rPrefix = k - wPrefix
        let bSuffix = totalR - rPrefix
        var cost = wPrefix
        if (bSuffix > cost) {
            cost = bSuffix
        }
        if (cost < ans) {
            ans = cost
        }
    }
    println(ans)
}
```

</details>
