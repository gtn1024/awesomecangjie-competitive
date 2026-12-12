import std.env.*
import std.convert.*

func ok(H: Int64, W: Int64, ph: Int64, pw: Int64): Bool {
    return ph + 2 <= H && pw + 2 <= W && (H - ph) % 2 == 0 && (W - pw) % 2 == 0
}

main() {
    let reader = getStdIn()
    let a = reader.readln().getOrThrow().split(" ", removeEmpty: true).map({ p: String => Int64.parse(p) })
    let H = a[0]
    let W = a[1]
    let h = a[2]
    let w = a[3]
    if (ok(H, W, h, w) || ok(H, W, w, h)) {
        println("Yes")
    } else {
        println("No")
    }
}
