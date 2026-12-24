module cars_assemble
  implicit none

  integer, parameter :: total_cars_per_speed = 221
  integer, parameter :: minutes_per_hour = 60

contains

  ! Task 1
  double precision function success_rate(speed)
    integer, intent(in) :: speed

    if (speed < 1) then
       success_rate = 0.0d0
    else if (speed < 5) then
       success_rate = 1.0d0
    else if (speed < 9) then
       success_rate = 0.9d0
    else if (speed < 10) then
       success_rate = 0.8d0
    else
       success_rate = 0.77d0
    end if
  end function success_rate

  ! Task 2
  double precision function production_rate_per_hour(speed)
    integer, intent(in) :: speed

    production_rate_per_hour = total_cars_per_speed * speed * success_rate(speed)
  end function production_rate_per_hour

  ! Task 3
  integer function working_items_per_minute(speed)
    integer, intent(in) :: speed

    working_items_per_minute = int(production_rate_per_hour(speed) / minutes_per_hour)
  end function working_items_per_minute

end module cars_assemble
