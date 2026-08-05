;Largest prime factor of 600,851,475,143.

define i64 @main() {
entry:
  br label %outer.loop
outer.loop:
  %x = phi i64 [ 600851475143, %entry ], [ %x.next, %outer.inc ]
  %d = phi i64 [ 2, %entry ], [ %d.next, %outer.inc ]
  %big = phi i64 [ -1, %entry ], [ %big.next, %outer.inc ]

  %d.sq = mul i64 %d, %d
  %outer.cond = icmp sle i64 %d.sq, %x
  br i1 %outer.cond, label %inner.loop, label %return
inner.loop:
  %x.inner = phi i64 [ %x, %outer.loop ], [ %x.inner.next, %inner.body ]
  %big.inner = phi i64 [ %big, %outer.loop ], [ %d, %inner.body ]

  %r.xd = srem i64 %x.inner, %d
  %inner.cond = icmp eq i64 %r.xd, 0
  br i1 %inner.cond, label %inner.body, label %inner.exit
inner.body:
  %x.inner.next = sdiv i64 %x.inner, %d
  br label %inner.loop
inner.exit:
  %x.next = phi i64 [ %x.inner, %inner.loop ]
  %big.next = phi i64 [ %big.inner, %inner.loop ]
  br label %outer.inc
outer.inc:
  %d.next = add i64 %d, 1
  br label %outer.loop
return:
  %x.final = phi i64 [ %x, %outer.loop ]
  %big.final = phi i64 [ %big, %outer.loop ]
  %gt1 = icmp sgt i64 %x.final, 1
  %rval = select i1 %gt1, i64 %x.final, i64 %big.final
  call void (ptr, ...) @printf(ptr @fmt, i64 %rval)
  ret i64 0
}

@fmt = private constant [ 5 x i8 ] c"%ld\0A\00"
declare void @printf(ptr, ...)
