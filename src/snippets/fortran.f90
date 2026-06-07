program main
   implicit none
   real, dimension(5) :: a = [ (i * 1.5, i = 1, 5) ]
   real, dimension(5) :: b
   character(len=*), parameter :: fmt = "(5f6.2)"

   b = sin(a) + cos(a)
   print fmt, b

   print "(a, f6.2)", "Max diff: ", maxval(abs(a - b))
end program main
