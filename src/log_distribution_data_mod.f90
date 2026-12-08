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
     Private
     Type ( Random_Number_Data ) :: RND
  Contains
    Procedure :: Log_Distribution
    Procedure :: Log_Distribution_Reset
  End Type Log_Distribution_Data
!
  Interface
!
     Module Function Log_Distribution ( LDD, Alpha, debug ) Result ( ans )
       Implicit None
       Class ( Log_Distribution_Data ), Intent(inout) :: LDD
       Real(KIND=rkind),                Intent(in)    :: Alpha
       Logical, Optional,               Intent(in)    :: debug
       Integer(KIND=ikind)                            :: ans
     End Function Log_Distribution
!
     Module Function Log_Distribution_Reset ( LDD ) Result ( Success )
       Implicit None
       Class ( Log_Distribution_Data ), Intent(inout) :: LDD
       Logical                                        :: Success
     End Function Log_Distribution_Reset
!
  End Interface
!
End Module log_distribution_data_mod
