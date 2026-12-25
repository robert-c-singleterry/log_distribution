Submodule ( log_distribution_data_mod ) log_distribution_data_smod
!
  Implicit None
!
Contains
!
!****************************************************************************************************
! Function to calculate Logarithmic Distribution
! From "Efficient Generation of Logarithmically Distributed Psudo-random Variables" by A.W. Kemp, 1981.
! For all alpha, use LS Algorithm
! Seed must be reset for EVERY use of Log_Distribution as 
!****************************************************************************************************
!
  Module Procedure Log_Distribution
!
    Real(KIND=rkind)    :: u1, p
!
    p = ( -alpha ) / log ( 1.0_rkind - alpha )
    u1 = LDD%RND%PRN ( index )
    ans = 1_ikind
    Do
       If ( u1 .le. p ) Then
          Exit
       Else
          u1 = u1 - p
          ans = ans + 1_ikind
          p = ( p * alpha * (ans-1_ikind) ) / ans
          Cycle
       End If
    End Do
!
  End Procedure Log_Distribution
!
!****************************************************************************************************
! Set the seed value for RND
!****************************************************************************************************
!
  Module Procedure set_Log_Distribution_Seed
     Success = .false.
     If ( .not. LDD%RND%set_Seed ( Seed ) ) Then
        Write ( *, '(a)' ) 'Log_Distribution_Seed: RND%set_Seed failed'
        Return
     End If
     Success = .true.
  End Procedure set_Log_Distribution_Seed
!
End Submodule log_distribution_data_smod
