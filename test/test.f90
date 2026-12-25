Program test
!
  Use kind_parameters_mod
  Use command_line_argument_data_mod
  Use log_distribution_data_mod
!
  Implicit None
!
  Integer(KIND=ikind), Parameter                   :: N=10, num=2
!
  Integer(KIND=ikind)                              :: i, j, LU, LD   !  1  2  3  4  5  6  7  8  9  0    1  2  3  4  5  6  7  8  9  0
  Integer(KIND=ikind),            Dimension(N,num) :: Ans = reshape ( [ 2, 1, 2, 1, 4, 7, 5, 2, 3, 8,   4, 1, 1, 1, 1, 1, 1, 3, 3, 3 ], [N,num] )
  Integer(KIND=ikind),            Dimension(  num) :: seed
  Real(KIND=rkind),               Dimension(  num) :: alpha
  Character(LEN=1024)                              :: FILE
  Logical                                          :: Error
!
  Type ( Command_Line_Argument_Data )              :: CLAD
  Type ( Log_Distribution_Data )                   :: LDD
!
!****************************************************************************************************
! Get the file anme with the input data
!****************************************************************************************************
!
  If ( CLAD%Command_Line_Argument ( 1, FILE ) ) Error Stop "Command line argument failed"
  If ( CLAD%get_LEN() .eq. 0_ikind ) Error Stop "No arguments"
!
!****************************************************************************************************
! Read the input data
!****************************************************************************************************
!
  Open ( newunit=LU, file=FILE, status='old' )
  Do i = 1, num
     Read ( unit=LU, fmt=* ) seed(i), alpha(i)
  End Do
  Close ( unit=LU )
!
!****************************************************************************************************
! Calculate and check the LD value
!****************************************************************************************************
!
  Do j = 1, num
     If ( .not. LDD%set_Log_Distribution_Seed ( seed(j) ) ) Error Stop "set seed failed"
     Do Concurrent ( i = 1:N ) Default ( none ) &
          Local ( LD )                          &
          Shared ( alpha, j, Ans )
        LD = LDD%Log_Distribution ( alpha(j), i )
        If ( LD .ne. Ans(i,j) ) Then
           Write (*,'(a,4(i2,1x))') 'j,i,LD,Ans = ', j, i, LD, Ans(i,j)
           Error Stop "Value failed"
        End If
     End Do
  End Do
!
!****************************************************************************************************
! Test Passed
!****************************************************************************************************
!
  Print *, 'Test passed.'
!
End Program test
