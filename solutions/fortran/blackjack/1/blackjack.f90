module blackjack
  implicit none

contains

  ! Task 1
  integer function parse_card(card)
    character(len=*), intent(in) :: card

    select case (card)
    case ("ace")
       parse_card = 11
    case ("ten", "jack", "queen", "king")
       parse_card = 10
    case ("nine")
       parse_card = 9
    case ("eight")
       parse_card = 8
    case ("seven")
       parse_card = 7
    case ("six")
       parse_card = 6
    case ("five")
       parse_card = 5
    case ("four")
       parse_card = 4
    case ("three")
       parse_card = 3
    case ("two")
       parse_card = 2
    case default
       parse_card = 0
    end select
  end function parse_card

  ! Task 2
  character function first_turn(card1, card2, dealer_card)
    character(len=*), intent(in) :: card1
    character(len=*), intent(in) :: card2
    character(len=*), intent(in) :: dealer_card

    select case (parse_card(card1) + parse_card(card2))
    case (22)
       first_turn = "P"
    case (21)
       if (parse_card(dealer_card) > 9) then
          first_turn = "S"
       else
          first_turn = "W"
       end if
    case (17:20)
       first_turn = "S"
    case (12:16)
       if (parse_card(dealer_card) > 6) then
          first_turn = "H"
       else
          first_turn = "S"
       end if
    case default
       first_turn = "H"
    end select
  end function first_turn

end module blackjack
