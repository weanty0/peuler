; Get the sum of numbers from 1 to 1000 that are multiplies of 3 or 5
; TODO: use libelx instead of libc.

define i64 @main(i64 %argc, ptr %argv) {
entry:
  br label %loop
loop:
  %i = phi i64 [ 1, %entry ], [ %i.next, %body ]
  %sum = phi i64 [ 0, %entry ], [ %sum.next, %body ]
  %i.next = add i64 %i, 1

  %r.divbyt = srem i64 %i, 3
  %r.divbyf = srem i64 %i, 5
  %is.divbyt = icmp eq i64 %r.divbyt, 0
  %is.divbyf = icmp eq i64 %r.divbyf, 0
  %do.sum = or i1 %is.divbyt, %is.divbyf
  br i1 %do.sum, label %sum.c, label %pass
sum.c:
  %csum = add i64 %sum, %i
  br label %body
pass:
  br label %body
body:
  %sum.next = phi i64 [ %sum, %pass ], [ %csum, %sum.c ]

  %is.done = icmp eq i64 %i.next, 1000
  br i1 %is.done, label %return, label %loop
return:
  call void (ptr, ...) @printf(ptr @fmt, i64 %sum.next)
  ret i64 0
}

declare void @printf(ptr, ...)
@fmt = private constant [ 4 x i8 ] c"%d\0A\00"
