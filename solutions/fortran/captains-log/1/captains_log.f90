module captains_log
  implicit none

contains

  ! Task 1
  function random_planet() result(planet)
    character(len=1) :: planet
    character(len=1), parameter :: planet_classes(*) = &
         ["D", "H", "J", "K", "L", "M", "N", "R", "T", "Y"]
    double precision :: x

    call random_number(x)
    planet = planet_classes(1 + floor(size(planet_classes) * x))
  end function random_planet

  ! Task 2
  function random_ship_registry_number() result(registry_number)
    character(len=8) :: registry_number
    double precision :: x

    call random_number(x)
    write(registry_number, "(a, i4.4)") "NCC-", 1000 + floor(9000 * x)
  end function random_ship_registry_number

  ! Task 3
  function random_stardate() result(stardate)
    double precision :: stardate
    double precision :: x

    call random_number(x)
    stardate = 41d3 + 1d3 * x
  end function random_stardate

  ! Task 4
  function random_stardate_v2() result(stardate)
    double precision :: stardate
    double precision :: x

    call random_number(x)
    stardate = (410000 + floor((1d4 + 1) * x)) / 1d1
  end function random_stardate_v2

  ! Task 5
  function random_stardates(n) result(stardates)
    integer, intent(in) :: n
    double precision :: stardates(n)
    integer :: i

    do i = 1, n
       stardates(i) = random_stardate()
    end do
  end function random_stardates

  function shuffle(array) result(shuffled)
    character(len=8), intent(in) :: array(:)
    character(len=8) :: shuffled(size(array))
    integer :: i, j
    double precision :: x
    character(len=8) :: tmp

    shuffled = array
    do i = size(shuffled), 2, -1
       call random_number(x)
       j = 1 + floor(i * x)
       tmp = shuffled(j)
       shuffled(j) = shuffled(i)
       shuffled(i) = tmp
    end do
  end function shuffle

  ! Task 6
  function pick_starships(starships, number_needed) result(picked)
    character(len=8), intent(in) :: starships(:)
    integer, intent(in) :: number_needed
    character(len=8) :: picked(number_needed)
    character(len=8) :: shuffled_starships(size(starships))
    integer :: i

    shuffled_starships = shuffle(starships)
    do i = 1, number_needed
       picked(i) = shuffled_starships(i)
    end do
  end function pick_starships

end module captains_log
