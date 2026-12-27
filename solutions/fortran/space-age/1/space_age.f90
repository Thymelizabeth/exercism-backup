
module space_age
  implicit none
contains

  double precision function age_in_years(planet, seconds)
    character(len=*), intent(in) :: planet
    double precision, intent(in) :: seconds
    
    select case(planet)
    case ("Mercury")
       age_in_years = seconds / 0.2408467d0
    case ("Venus")
       age_in_years = seconds / 0.61519726d0
    case ("Mars")
       age_in_years = seconds / 1.8808158d0
    case ("Jupiter")
       age_in_years = seconds / 11.862615d0
    case ("Saturn")
       age_in_years = seconds / 29.447498d0
    case ("Uranus")
       age_in_years = seconds / 84.016846d0
    case ("Neptune")
       age_in_years = seconds / 164.79132d0
    case default
       age_in_years = seconds
    end select
    age_in_years = age_in_years / 365.25d0 / 24d0 / 60d0 / 60d0
  end function

end module
