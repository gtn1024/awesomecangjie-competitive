---
oj: dmy
pid: '619'
title: '[R86B]笔记'
difficulty: 入门
tags:
  - 模拟
  - BFS
timeLimit: 1s
memoryLimit: 512m
---

> 对于 $100\%$ 的数据，$1\leq n\leq 100$，$1\leq a_i\leq 100$。

## 思路

笔记的传播规则是：已经拿到笔记的同学 $x$ 可以把笔记传给相邻且成绩不超过他的同学 $y$（$a_y\leq a_x$）。这本质上是在一条链上做广度优先搜索：

1. 先找出所有人成绩的最大值 $mx$，把所有 $a_i=mx$ 的同学标记为已拿到笔记，并全部放入队列作为起点。
2. 依次从队列取出同学 $x$，检查他左右两个相邻同学：若尚未拿到笔记且成绩不超过 $a_x$，就标记并入队。
3. 队列处理完毕后，统计拿到笔记的总人数。

由于每个同学最多入队一次，模拟过程与题面描述完全一致，直接 BFS 即可。

## 复杂度

时间复杂度 $O(n)$，空间复杂度 $O(n)$。

## 仓颉实现

<details>
<summary>查看仓颉实现</summary>

```cangjie
import std.env.*
import std.convert.*

main() {
    let reader = getStdIn()
    let n = Int64.parse(reader.readln().getOrThrow())
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    var mx: Int64 = 0
    for (i in 0..n) {
        if (a[i] > mx) {
            mx = a[i]
        }
    }
    let vis = Array<Bool>(n, { _ => false })
    let que = Array<Int64>(n, { _ => 0 })
    var head: Int64 = 0
    var tail: Int64 = 0
    for (i in 0..n) {
        if (a[i] == mx) {
            vis[i] = true
            que[tail] = i
            tail += 1
        }
    }
    while (head < tail) {
        let x = que[head]
        head += 1
        if (x > 0 && !vis[x - 1] && a[x - 1] <= a[x]) {
            vis[x - 1] = true
            que[tail] = x - 1
            tail += 1
        }
        if (x + 1 < n && !vis[x + 1] && a[x + 1] <= a[x]) {
            vis[x + 1] = true
            que[tail] = x + 1
            tail += 1
        }
    }
    var ans: Int64 = 0
    for (i in 0..n) {
        if (vis[i]) {
            ans += 1
        }
    }
    println(ans)
}
```

</details>
