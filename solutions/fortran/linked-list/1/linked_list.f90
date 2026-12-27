module linked_list
  implicit none

  type :: list_t
     type(node), pointer :: first => null()
     type(node), pointer :: last => null()
     integer :: len = 0
  end type list_t

  type :: node
     type(node), pointer :: prev => null()
     type(node), pointer :: next => null()
     integer :: val
  end type node

contains

  function new() result(list)
    type(list_t) :: list

    list = list_t()
  end function new

  subroutine push(list, val)
    type(list_t), intent(inout) :: list
    integer, intent(in) :: val
    type(node), pointer :: data

    allocate(data)
    data%prev => list%last
    data%val = val
    if (associated(list%last)) then
       list%last%next => data
    else
       list%first => data
    end if
    list%last => data
    list%len = list%len + 1
  end subroutine push

  function pop(list) result(val)
    type(list_t), intent(inout) :: list
    integer :: val
    type(node), pointer :: popped

    popped => list%last
    list%last => popped%prev
    if (associated(list%last)) then
       list%last%next => null()
    else
       list%first => null()
    end if
    val = popped%val
    list%len = list%len - 1
    deallocate(popped)
  end function pop

  subroutine unshift(list, val)
    type(list_t), intent(inout) :: list
    integer, intent(in) :: val
    type(node), pointer :: data

    allocate(data)
    data%next => list%first
    data%val = val
    if (associated(list%first)) then
       list%first%prev => data
    else
       list%last => data
    end if
    list%first => data
    list%len = list%len + 1
  end subroutine unshift

  function shift(list) result(val)
    type(list_t), intent(inout) :: list
    integer :: val
    type(node), pointer :: shifted

    shifted => list%first
    list%first => shifted%next
    if (associated(list%first)) then
       list%first%prev => null()
    else
       list%last => null()
    end if
    val = shifted%val
    list%len = list%len - 1
    deallocate(shifted)
  end function shift

  function length(list) result(n)
    type(list_t), intent(in) :: list
    integer :: n

    n = list%len
  end function length

  subroutine delete(list, val)
    type(list_t), intent(inout) :: list
    integer :: val
    type(node), pointer :: cur

    cur => list%first
    do while (associated(cur))
       if (cur%val == val) then
          if (associated(cur, list%first)) then
             list%first => cur%next
          end if
          if (associated(cur, list%last)) then
             list%last => cur%prev
          end if
          if (associated(cur%prev)) then
             cur%prev%next => cur%next
          end if
          if (associated(cur%next)) then
             cur%next%prev => cur%prev
          end if
          list%len = list%len - 1
          exit
       end if
       cur => cur%next
    end do
  end subroutine delete

  subroutine destroy(list)
    type(list_t), intent(inout) :: list
    integer :: unused

    do while (list%len > 0)
       unused = pop(list)
    end do
  end subroutine destroy

end module
