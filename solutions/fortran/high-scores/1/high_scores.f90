module high_scores
  implicit none

contains

  function scores(score_list)
    integer, dimension(:), intent(in) :: score_list
    integer, dimension(size(score_list)) :: scores

    scores = score_list
  end function

  integer function latest(score_list)
    integer, dimension(:), intent(in) :: score_list

    latest = score_list(size(score_list))
  end function

  integer function personalBest(score_list)
    integer, dimension(:), intent(in) :: score_list

    personalBest = maxval(score_list)
  end function

  function personalTopThree(score_list)
    integer, dimension(:), intent(in) :: score_list
    integer, dimension(3) :: personalTopThree
    integer :: i

    personalTopThree = 0
    do i = 1, size(score_list)
       if (score_list(i) > personalTopThree(1)) then
          personalTopThree = [score_list(i), personalTopThree(:2)]
       else if (score_list(i) > personalTopThree(2)) then
          personalTopThree = [personalTopThree(1), score_list(i), personalTopThree(2)]
       else if (score_list(i) > personalTopThree(3)) then
          personalTopThree = [personalTopThree(:2), score_list(i)]
       end if
    end do
  end function

end module
