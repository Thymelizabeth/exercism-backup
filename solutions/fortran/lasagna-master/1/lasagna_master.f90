module lasagna_master
  implicit none

  integer, parameter :: noodles_per_layer = 50
  double precision, parameter :: sauce_per_layer = 0.2d0

contains

  ! Task 1
  integer function preparation_time(layers, minutes_per_layer)
    character(len=*), intent(in) :: layers(:)
    integer, intent(in) :: minutes_per_layer

    preparation_time = size(layers) * minutes_per_layer
  end function preparation_time

  ! Task 2
  subroutine quantities(layers, noodles, sauce)
    character(len=*), intent(in) :: layers(:)
    integer, intent(out) :: noodles
    double precision, intent(out) :: sauce
    integer :: i

    noodles = 0
    sauce = 0d0
    do i = 1, size(layers)
       select case (layers(i))
       case ("noodles")
          noodles = noodles + noodles_per_layer
       case ("sauce")
          sauce = sauce + sauce_per_layer
       end select
    end do
  end subroutine quantities

  ! Task 3
  subroutine add_secret_ingredient(friends_list, my_list)
    character(len=*), intent(in) :: friends_list(:)
    character(len=*), intent(inout) :: my_list(:)

    my_list(size(my_list)) = friends_list(size(friends_list))
  end subroutine add_secret_ingredient

  ! Task 4
  subroutine scale_recipe(amounts, portions, scaled)
    double precision, intent(in) :: amounts(:)
    integer, intent(in) :: portions
    double precision, intent(out) :: scaled(:)
    integer :: i

    do i = 1, size(amounts)
       scaled(i) = amounts(i) * portions / 2d0
    end do
  end subroutine scale_recipe

end module lasagna_master
