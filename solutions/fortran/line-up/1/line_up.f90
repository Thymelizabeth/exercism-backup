module line_up
  implicit none
contains

  function lineUp(name, number)
    character(len=*), intent(in) :: name
    integer, intent(in) :: number
    character(len=:), allocatable :: lineUp
    character(len=2) :: ending

    select case(mod(number, 10))
    case (1)
       if (mod(number, 100) == 11) then
          ending = "th"
       else
          ending = "st"
       end if
    case (2)
       if (mod(number, 100) == 12) then
          ending = "th"
       else
          ending = "nd"
       end if
    case (3)
       if (mod(number, 100) == 13) then
          ending = "th"
       else
          ending = "rd"
       end if
    case default
       ending = "th"
    end select
    allocate(character(len=len(name) + digits(number) + len(ending) + 50) :: lineUp)
    write(lineUp, "(a, a, i0, a, a)") name, ", you are the ", number, ending, " customer we serve today. Thank you!"
  end function

end module
