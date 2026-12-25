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
    Procedure :: set_Log_Distribution_Seed
  End Type Log_Distribution_Data
!
  Interface
!
     Module Pure Function Log_Distribution ( LDD, Alpha, index ) Result ( ans )
       Implicit None
       Class ( Log_Distribution_Data ), Intent(in) :: LDD
       Real(KIND=rkind),                Intent(in) :: Alpha
       Integer(KIND=ikind),             Intent(in) :: index
       Integer(KIND=ikind)                         :: ans
     End Function Log_Distribution
!
     Module Function set_Log_Distribution_Seed ( LDD, Seed ) Result ( Success )
       Implicit None
       Class ( Log_Distribution_Data ), Intent(out) :: LDD
       Integer(KIND=ikind),             Intent(in)  :: Seed
       Logical                                      :: Success
     End Function set_Log_Distribution_Seed
!
  End Interface
!
End Module log_distribution_data_mod
