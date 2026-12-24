module pipers_pie
  implicit none

contains

  ! Task 1
  recursive integer function factorial(n) result(fac)
    integer, intent(in) :: n

    if (n < 1) then
       fac = 1
    else
       fac = n * factorial(n - 1)
    end if
  end function factorial

  ! Task 2
  recursive integer function double_factorial(n) result(dfac)
    integer, intent(in) :: n

    if (n <= 1) then
       dfac = 1
    else if (n == 2) then
       dfac = 2
    else
       dfac = n * double_factorial(n - 2)
    end if
  end function double_factorial

  ! Task 3
  double precision function pipers_pi(limit)
    integer, intent(in) :: limit
    integer :: k

    pipers_pi = 0d0
    do k = 0, limit
       pipers_pi = pipers_pi + dble(factorial(k)) / double_factorial(2 * k + 1)
    end do
    pipers_pi = pipers_pi * 2
  end function pipers_pi

end module pipers_pie
