;Calculate the difference between the sum of the squares and the square of the sum of the first 100 natural numbers

define i64 @powt(i64 %x) {
  %r = mul i64 %x, %x
  ret i64 %r
}

define i64 @main() {
entry:
  br label %sum.pow.loop
sum.pow.loop:
  %i.sum = phi i64 [ 0, %entry ], [ %i.sum.next, %sum.pow.loop ]
  %sum.pow = phi i64 [ 0, %entry ], [ %sum.pow.next, %sum.pow.loop ]
  %i.sum.next = add i64 %i.sum, 1
  %sum.pow.next = add i64 %sum.pow, %i.sum
  %is.sum.over = icmp eq i64 %i.sum, 100
  br i1 %is.sum.over, label %pow.sum.loop, label %sum.pow.loop
pow.sum.loop:
  %i.pow = phi i64 [ 0, %sum.pow.loop ], [ %i.pow.next, %pow.sum.loop ]
  %pow.sum = phi i64 [ 0, %sum.pow.loop ], [ %pow.sum.next, %pow.sum.loop ]
  %i.pow.next = add i64 %i.pow, 1
  %i.sq = call i64 @powt(i64 %i.pow)
  %pow.sum.next = add i64 %pow.sum, %i.sq
  %is.pow.over = icmp eq i64 %i.pow, 100
  br i1 %is.pow.over, label %return, label %pow.sum.loop
return:
  %sum.pow.final = call i64 @powt(i64 %sum.pow.next)
  %diff = sub i64 %sum.pow.final, %pow.sum.next
  call void (ptr, ...) @printf(ptr @fmt, i64 %diff)
  ret i64 0
}

@fmt = private constant [ 4 x i8 ] c"%d\0A\00"
declare void @printf(ptr, ...)
