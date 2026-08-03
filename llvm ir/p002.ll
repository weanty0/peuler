;Find the sum of even fib numbers. F(n) =< 4,000,000

define i64 @fib(i64 %n) {
entry:
  %is.zero = icmp eq i64 %n, 0
  br i1 %is.zero, label %rz, label %pre.loop
rz:
  ret i64 0
pre.loop:
  br label %loop
loop:
  %i = phi i64 [ 0, %pre.loop ], [ %i.next, %loop ]
  %a = phi i64 [ 0, %pre.loop ], [ %b, %loop ]
  %b = phi i64 [ 1, %pre.loop ], [ %sum, %loop ]
  %sum = add i64 %a, %b
  %i.next = add i64 %i, 1
  %is.done = icmp eq i64 %i, %n
  br i1 %is.done, label %return, label %loop
return:
  ret i64 %sum
}

define i64 @main() {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %i.next, %bdy ]
  %sum = phi i64 [ 0, %entry ], [ %sum.next, %bdy ]
  %i.next = add i64 %i, 1
  %fib.n = call i64 @fib(i64 %i)
  %is.ltfm = icmp sle i64 %fib.n, 4000000
  %r.even = srem i64 %fib.n, 2
  %is.even = icmp eq i64 %r.even, 0
  %good.num = and i1 %is.ltfm, %is.even
  br i1 %good.num, label %adds, label %pass
adds:
  %csum = add i64 %sum, %fib.n
  br label %bdy
pass:
  br label %bdy
bdy:
  %sum.next = phi i64 [ %sum, %pass ], [ %csum, %adds ]
  br i1 %is.ltfm, label %loop, label %return
return:
  call void (ptr, ...) @printf(ptr @fmt, i64 %sum.next)
  ret i64 0
}

@fmt = private constant [ 4 x i8 ] c"%d\0A\00"
declare void @printf(ptr, ...)
