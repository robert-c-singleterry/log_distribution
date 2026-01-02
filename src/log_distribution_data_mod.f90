Module log_distribution_data_mod
!
  Use kind_parameters_mod
  Use random_number_data_mod
!
  Implicit None
!
!****************************************************************************************************
! Contains Function for calculating a Log distribution 
!****************************************************************************************************
!
  Private 
  Public :: Log_Distribution_Data
!
  Type Log_Distribution_Data
  Contains
    Procedure :: Log_Distribution
  End Type Log_Distribution_Data
!
  Interface
!
     Module Function Log_Distribution ( LDD, RND, Alpha, debug ) Result ( ans )
       Implicit None
       Class ( Log_Distribution_Data ), Intent(inout) :: LDD
       Type ( Random_Number_Data ),     Intent(inout) :: RND
       Real(KIND=rkind),                Intent(in)    :: Alpha
       Logical, Optional,               Intent(in)    :: debug
       Integer(KIND=ikind)                            :: ans
     End Function Log_Distribution
!
  End Interface
!
End Module log_distribution_data_mod
