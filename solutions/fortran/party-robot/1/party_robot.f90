module party_robot
  implicit none

contains

  ! Task 1
  function welcome(name) result(message)
    character(len=*), intent(in) :: name
    character(len=:), allocatable :: message

    message = "Welcome to my party, " // name // "!"
  end function welcome

  ! Task 2
  function happy_birthday(name, age) result(message)
    character(len=*), intent(in) :: name
    integer, intent(in) :: age
    character(len=:), allocatable :: message

    allocate(character(len=40 + len(name) + digits(age)) :: message)
    write(message, "(a, a, a, i0, a)") "Happy birthday ", name,  "! You are now ", age, " years old!"
    message = trim(message)
  end function happy_birthday

  ! Task 3
  function assign_table(name, table, neighbor, direction, distance) result(message)
    character(len=*), intent(in) :: name
    integer, intent(in) :: table
    character(len=*), intent(in) :: neighbor
    character(len=*), intent(in) :: direction
    double precision, intent(in) :: distance
    character(len=:), allocatable :: message

    allocate(character(len=129 + len(name) + 3 + len(neighbor) + len(direction) + digits(distance)) :: message)
    write(message, "(a, a, a, i3.3, a, a, a, f0.1, a, a, a)") "Welcome to my party, ", trim(name), &
         "! You have been assigned to table ", table, ". Your table is ", trim(direction), &
         ", exactly ", distance, " meters from here. You will be sitting next to ", &
         trim(neighbor), "."
    message = trim(message)
  end function assign_table

  ! Task 4
  integer function table_number(card)
    character(len=*), intent(in) :: card

    read(card, *) table_number
  end function table_number

end module party_robot
