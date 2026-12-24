module lillys_lasagna_leftovers
  implicit none

contains

  ! Task 1
  integer function preparation_time(num_layers, minutes_per_layer)
    integer, intent(in) :: num_layers
    integer, intent(in), optional :: minutes_per_layer
    integer :: min_per_layer

    if (present(minutes_per_layer)) then
       min_per_layer = minutes_per_layer
    else
       min_per_layer = 19
    end if
    
    preparation_time = num_layers * min_per_layer
  end function preparation_time

  ! Task 2
  integer function remaining_minutes_in_oven(cooking_style)
    character(len=*), intent(in), optional :: cooking_style

    if (present(cooking_style)) then
       select case(cooking_style)
       case ("very short")
          remaining_minutes_in_oven = 137
       case ("shorter")
          remaining_minutes_in_oven = 237
       case ("longer")
          remaining_minutes_in_oven = 437
       case ("very long")
          remaining_minutes_in_oven = 537
       case default
          remaining_minutes_in_oven = 337
       end select
    else
       remaining_minutes_in_oven = 337
    end if
  end function remaining_minutes_in_oven

  ! Task 3
  integer function split_leftovers(weight, human, alien)
    integer, intent(in) :: weight
    integer, intent(in), optional :: human
    integer, intent(in), optional :: alien
    integer :: human_containers
    integer :: alien_containers

    if (present(human)) then
       human_containers = human
    else
       human_containers = 10
    end if

    if (present(alien)) then
       alien_containers = alien
    else
       alien_containers = 10
    end if
    
    split_leftovers = weight - alien_containers - human_containers
  end function split_leftovers

  ! Task 4
  subroutine share_leftovers(weight, people, portion, remainder)
    integer, intent(in) :: weight
    integer, intent(in) :: people
    integer, intent(out) :: portion
    integer, intent(out), optional :: remainder

    portion = weight / people
    if (present(remainder)) then
       remainder = mod(weight, people)
    end if
  end subroutine share_leftovers

end module lillys_lasagna_leftovers
