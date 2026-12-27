module resistor_color_duo
  implicit none

contains

  integer function value(colors)
    character(len=*), intent(in) :: colors(:)

    value = val(colors(1)) * 10 + val(colors(2))
  end function value

  integer function val(color)
    character(len=*), intent(in) :: color

    select case (color)
    case ("black")
       val = 0
    case ("brown")
       val = 1
    case ("red")
       val = 2
    case ("orange")
       val = 3
    case ("yellow")
       val = 4
    case ("green")
       val = 5
    case ("blue")
       val = 6
    case ("violet")
       val = 7
    case ("grey")
       val = 8
    case ("white")
       val = 9
    case default
       val = -100
    end select
  end function val
  
end module resistor_color_duo
