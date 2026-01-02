Program test
!
  Use kind_parameters_mod
  Use command_line_argument_data_mod
  Use random_number_data_mod
  Use log_distribution_data_mod
!
  Implicit None
!
  Integer(KIND=ikind), Parameter                 :: N=10
  Integer(KIND=ikind)                            :: i, j, LU, LD
  Integer(KIND=ikind),            Dimension(N,2) :: Ans = reshape ( [ 11, 1, 2, 2, 1, 1,  2, 1, 1, 1, 4, 1, 1, 6, 2, 3, 10, 2, 2, 1 ], [N,2] )
  Real(KIND=rkind),               Dimension(  2) :: alpha
  Character(LEN=1024)                            :: FILE
  Logical                                        :: Error
!
  Type ( Command_Line_Argument_Data )            :: CLAD
  Type ( Random_Number_Data )                    :: RND
  Type ( Log_Distribution_Data )                 :: LDD
!
! Get the file anme with the input data
!
  Error = CLAD%Command_Line_Argument ( 1, FILE )
!
! Read the input data
!
  Open ( newunit=LU, file=FILE, status='old' )
  Read ( unit=LU, fmt=* ) ( alpha(i), i=1,2 )
  Close ( unit=LU )
!
! Calculate the LD value
!
  Do j = 1, 2
     Do i = 1, N
        LD = LDD%Log_Distribution ( RND, alpha(j) )
        If ( LD .ne. Ans(i,j) ) Then
           Write (*,'(a,4(i2,1x))') 'j,i,LD,Ans = ', j, i, LD, Ans(i,j)
           Error Stop "Value failed"
        End If
     End Do
  End Do
!
! Test Passed
!
  Print *, 'Test passed.'
!
End Program test
