module robot_revolution
  implicit none

contains

  ! Task 1
  function orient_robot(vectors) result(orientation)
    double precision, intent(in) :: vectors(:, :)
    double precision :: orientation(size(vectors, 1), size(vectors, 2))
    integer :: i

    do i = 1, size(vectors, 1)
       orientation(i, :) = vectors(i, :) / norm2(vectors, dim=1)
    end do
  end function orient_robot

  ! Task 2
  function rotate_robot(orientation, angle) result(rotated)
    double precision, intent(in) :: orientation(:, :)
    double precision, intent(in) :: angle
    double precision :: rotated(size(orientation, 1), size(orientation, 2))
    integer :: i

    do i = 1, size(orientation, 2)
       rotated(:, i) = matmul(reshape([cos(angle), -sin(angle), &
                                       sin(angle), cos(angle)], [2, 2], order=[2, 1]), orientation(:, i))
    end do
  end function rotate_robot

  ! Task 3
  logical function robot_oriented(orientation, direction)
    double precision, intent(in) :: orientation(:, :)
    double precision, intent(in) :: direction(:)
    integer :: i

    robot_oriented = .false.
    do i = 1, size(orientation, 2)
       robot_oriented = robot_oriented .or. abs(dot_product(direction / norm2(direction), orientation(:, i)) - 1d0) < 1d-9
    end do
  end function robot_oriented

  ! Task 4
  function body_location(orientation, position) result(body)
    double precision, intent(in) :: orientation(:, :)
    double precision, intent(in) :: position(:)
    double precision :: body(size(orientation, 1), size(orientation, 2))
    integer :: i

    do i = 1, size(orientation, 2)
       body(:, i) = orientation(:, i) + position
    end do
  end function body_location

end module robot_revolution
