module exercism_matrix
  implicit none

contains

  ! Task 1
  function exercism_logo() result(logo)
    integer :: logo(11, 18)

    logo = reshape([0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, &
  0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, &
  0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, &
  0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 1, 0, &
  0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, &
  1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, &
  0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, &
  0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, &
  0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0, &
  0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, &
  0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0], [11, 18], order=[2, 1])
  end function exercism_logo

  ! Task 2
  function frown(logo) result(sad_logo)
    integer, intent(in) :: logo(:, :)
    integer :: sad_logo(size(logo, 1), size(logo, 2))

    sad_logo = logo
    sad_logo(7, :) = logo(9, :)
    sad_logo(9, :) = logo(7, :)
  end function frown

  ! Task 3
  function stickerwall(logo) result(wall)
    integer, intent(in) :: logo(:, :)
    integer :: wall(2 * size(logo, 1) + 1, 2 * size(logo, 2))

    wall(:size(logo, 1), :size(logo, 2)) = logo
    wall(:size(logo, 1), size(logo, 2) + 1:) = frown(logo)
    wall(size(logo, 1) + 1, :) = 1
    wall(size(logo, 1) + 2:, :size(logo, 2)) = frown(logo)
    wall(size(logo, 1) + 2:, size(logo, 2) + 1:) = logo
  end function stickerwall

  ! Task 4
  function column_pixel_count(dots) result(counts)
    integer, intent(in) :: dots(:, :)
    integer :: counts(size(dots, 1), size(dots, 2))

    counts = merge(dots, spread(sum(dots, dim=1), dim=1, ncopies=size(dots, 2)), dots == 0)
  end function column_pixel_count

  ! Task 5
  function lie_down(logo) result(sideways)
    integer, intent(in) :: logo(:, :)
    integer :: sideways(size(logo, 2), size(logo, 1))

    sideways = reshape(logo, [size(logo, 2), size(logo, 1)], order=[2, 1])
  end function lie_down

end module exercism_matrix
