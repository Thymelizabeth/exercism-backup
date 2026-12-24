module log_levels
  implicit none

contains

  ! Task 1
  function message(line) result(msg)
    character(len=*), intent(in) :: line
    character(len=:), allocatable :: msg

    msg = trim(adjustl(line(index(line, ":") + 1:)))
  end function message

  ! Task 2
  function log_level(line) result(level)
    character(len=*), intent(in) :: line
    character(len=:), allocatable :: level

    level = line(2:index(line, "]") - 1)
  end function log_level

  ! Task 3
  function reformat(line) result(formatted)
    character(len=*), intent(in) :: line
    character(len=:), allocatable :: formatted

    formatted = message(line) // " (" // log_level(line) // ")"
  end function reformat

end module log_levels
