module resistor_color
  implicit none

contains

  integer function color_code(color)
    character(len=*), intent(in) :: color

    color_code = findloc(colors(), color, dim=1) - 1
  end function color_code

  function colors()
    character(len=6), allocatable :: colors(:)

    colors = [character(len=6) :: "black", "brown", "red", "orange", "yellow", "green", "blue", "violet", "grey", "white"]
  end function colors

end module resistor_color
