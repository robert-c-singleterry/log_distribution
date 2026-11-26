Submodule ( log_distribution_data_mod ) log_distribution_data_smod
!
  Implicit None
!
Contains
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
! Function to calculate Logarithmic Distribution
! From "Efficient Generation of Logarithmically Distributed Psudo-ransom Variables" by A.W. Kemp, 1981.
! For all alpha, use LS Algorithm
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure Log_Distribution
!
!****************************************************************************************************
! Local:
!   cnt - Number of iterations
!   u1  - Random number
!   t   - Temporary variable
!   p   - Temporary variable
!****************************************************************************************************
!
    Integer(KIND=ikind) :: cnt
    Real(KIND=rkind)    :: u1, t, p
    Logical             :: yes
!
    If ( Present(debug) ) Then
       yes = debug
    Else
       yes = .false.
    End If
!
    If ( .not. LDD%RND%get_RN_Init() ) Then
       u1 = LDD%RND%RN ( 1234567890_ikind )
    End If
!
    t = ( -alpha ) / log ( 1.0_rkind - alpha )
    u1 = LDD%RND%RN()
    ans = 1_ikind
    p   = t
    If ( yes ) cnt = 0_ikind
    Do
       If ( yes ) Then
          Write ( *, '(5x,a,i3,2(1x,1pe14.7),i3)' ) 'cnt, u1, p, ans = ', cnt, u1, p, ans
       End If
       If ( u1 .le. p ) Then
          Exit
       Else
          u1 = u1 - p
          ans = ans + 1_ikind
          p = ( p * alpha * (ans-1_ikind) ) / ans
          If ( yes ) cnt = cnt + 1_ikind
          Cycle
       End If
    End Do
!
  End Procedure Log_Distribution
!
End Submodule log_distribution_data_smod
