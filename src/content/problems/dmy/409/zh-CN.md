---
title: '[R66A] Accepted'
---

> 数据规模：$0 \le a \le b \le 10^9$，$b \ge 1$。

## 思路

获得满分当且仅当得分 $a$ 等于满分 $b$，比较后输出对应文案。

复杂度：时间 $O(1)$，空间 $O(1)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

<<< ./solution.cj

</details>

要点：

- 满分判断就是 `a == b`，两个输出文案与样例一致，直接原样输出。
