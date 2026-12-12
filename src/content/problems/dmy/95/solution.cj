import std.console.*
import std.convert.*

main() {
    let MOD: UInt32 = 998244353
    let MAX: Int64 = 8000
    // dp[i][j] = number of ways to partition j into i positive parts.
    // Only j >= i is meaningful. Use a triangular layout to save memory:
    // for row i, store values for j in [i, MAX] in length (MAX - i + 1),
    // i.e. index k corresponds to j = i + k.
    // MOD < 2^31, so MOD+MOD < 2^32 fits in UInt32 without overflow.
    var dp = Array<Array<UInt32>>(MAX + 1, { _ => Array<UInt32>(0, { _ => UInt32(0) }) })
    // dp[0][0] = 1 (empty partition of 0); all other dp[0][k>0] = 0.
    let row0 = Array<UInt32>(MAX + 1, { _ => UInt32(0) })
    row0[0] = UInt32(1)
    dp[0] = row0
    var i: Int64 = 1
    while (i <= MAX) {
        let len: Int64 = MAX - i + 1
        let row = Array<UInt32>(len, { _ => UInt32(0) })
        var k: Int64 = 0
        while (k < len) {
            // dp[i][j] = dp[i-1][j-1] + dp[i][j-i], where j = i + k.
            // part 1: dp[i-1][j-1] -> previous row index k (since (j-1)-(i-1)=k).
            var v = dp[i - 1][k]
            // part 2: dp[i][j-i] -> current row index k-i, valid only if k-i >= 0.
            if (k >= i) {
                v = v + row[k - i]
                if (v >= MOD) {
                    v = v - MOD
                }
            }
            row[k] = v
            k = k + 1
        }
        dp[i] = row
        i = i + 1
    }
    let reader = Console.stdIn
    let t = Int64(reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })[0])
    var count: Int64 = 0
    while (count < t) {
        count = count + 1
        let parts = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p => Int64.parse(p) })
        let n = parts[0]
        let m = parts[1]
        // dp[n][m]: row n index for value m is m - n.
        let ans = Int64(dp[n][m - n])
        println(ans)
    }
}
