! Fortran example
program factorial
  implicit none
  integer :: n, result

  n = 5
  result = 1

  do while (n > 0)
    result = result * n
    n = n - 1
  end do

  print *, "result:", result
end program factorial
