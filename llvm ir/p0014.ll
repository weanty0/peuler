define i64 @main() {
entry:
  br label %loop.out
loop.out:
  %num = phi i64 [ 3, %entry ], [ %num.next, %outer.final ]
  %longest = phi i64 [ 3, %entry ], [ %clong, %outer.final ]
  %longlen = phi i64 [ 1, %entry ], [ %clonglen, %outer.final ]
  %isnt.valid = icmp eq i64 %num, 1000000
  br i1 %isnt.valid, label %end, label %loop.inner
loop.inner:
  %num.inner = phi i64 [ %num, %loop.out ], [ %num.inner.next, %loop.inner.post ]
  %len = phi i64 [ 1, %loop.out ], [ %len.next, %loop.inner.post ]
  %is.over = icmp eq i64 %num.inner, 1
  br i1 %is.over, label %outer.final, label %loop.inner.body
loop.inner.body:
  %num.mod = srem i64 %num.inner, 2
  %is.even = icmp eq i64 %num.mod, 0
  br i1 %is.even, label %inner.even, label %inner.odd
inner.even:
  %num.even.next = sdiv i64 %num.inner, 2
  br label %loop.inner.post
inner.odd:
  %tnum = mul i64 %num.inner, 3
  %num.odd.next = add i64 %tnum, 1
  br label %loop.inner.post
loop.inner.post:
  %num.inner.next = phi i64 [ %num.even.next, %inner.even ], [ %num.odd.next, %inner.odd ]
  %len.next = add i64 %len, 1
  br label %loop.inner
outer.final:
  %is.new.bigger = icmp slt i64 %longlen, %len
  %clong = select i1 %is.new.bigger, i64 %num, i64 %longest
  %clonglen = select i1 %is.new.bigger, i64 %len, i64 %longlen
  %num.next = add i64 %num, 1
  br label %loop.out
end:
  call void (ptr, ...) @printf(ptr @data, i64 %longest)
  ret i64 0
}

declare void @printf(ptr, ...)
@data = private constant [ 4 x i8 ] c"%d\0A\00"
