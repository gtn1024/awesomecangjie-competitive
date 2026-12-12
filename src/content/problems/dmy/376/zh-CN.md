---
title: '[R60D] 药品'
---

> 数据规模：$1 \le x,y \le 10^9$，$1 \le v \le u \le 10^9$。

## 思路

二分天数 $mid$，判定 $mid$ 天内能否吃完 $x$ 片 A 和 $y$ 片 B。

每天对每种药最多吃一片；任意连续 $u$ 天中最多 $v$ 天既吃 A 又吃 B。所以 $mid$ 天内能同时吃两种的天数上界为：

$$bothMax=\left\lfloor\frac{mid}{u}\right\rfloor\times v+\min(mid\bmod u,\ v)$$

即把 $mid$ 天按每 $u$ 天一段分段，每段前 $v$ 天用于双吃，剩余只吃一种。这个上界是可以取到的。

设实际双吃天数为 $d$，则单吃天数为 $mid-d$。双吃日每天同时消耗一片 A 和一片 B，单吃日每天最多消耗一片（某一种）。为了尽快吃完，让双吃天数尽量大：

$$d=\min(x,\ y,\ bothMax)$$

此时总消耗能力为：双吃贡献 $d$ 片 A 和 $d$ 片 B，剩余 $x-d$ 片 A 与 $y-d$ 片 B 必须在 $mid-d$ 天单吃日里吃完，即需要

$$(x-d)+(y-d)\le mid-d\quad\Longleftrightarrow\quad x+y-d\le mid$$

因此 $mid$ 天可行当且仅当 $x+y-\min(x,y,bothMax)\le mid$。在 $[0,x+y]$ 上二分即可。

时间复杂度 $O(\log(x+y))$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>

## 要点

- **双吃天数上界**：把 $mid$ 按 $u$ 分段，每段前 $v$ 天双吃，得到 $bothMax=\lfloor mid/u\rfloor\cdot v+\min(mid\bmod u,v)$，这是「同时吃两种」天数的最大可能值。
- **贪心**：双吃日同时消耗两边，效率最高，所以取 $d=\min(x,y,bothMax)$，剩余药片必须落在 $mid-d$ 个单吃日里，化简得判定式 $x+y-d\le mid$。
- 整个判定与值域都落在 $\mathrm{Int64}$ 内（$x+y\le2\times10^9$），无需高精度。
