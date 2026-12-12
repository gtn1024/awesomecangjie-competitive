---
title: '[R6A] wow'
---

> 数据规模：$1 \le n \le 10^6$。

## 思路

枚举起点 $i$（$0 \le i \le n - 3$），判断 $S[i..i+2]$ 是否为 `wow`，是则答案加一。注意 `wowow` 中两个 `wow` 重叠，需要按起点逐个枚举，不能用不重叠匹配。

复杂度：时间 $O(n)$，空间 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>
