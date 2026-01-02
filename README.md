# Description

This project impliments the algorithm in "Efficient Generation of Logarithmically Distributed Psudo-ransom Variables" by A.W. Kemp, 1981.  The single input can be anything.  The answer is an integer.  The psuedo-random number generator from the my_random_number project is used.

# Objects Created

Objects created
- Log_Distribution_Data

Public functions
- Log_Distribution ( RND, Alpha, debug )
   * RND    - Random_Number_Data: the random number data type to generate random numbers
   * Alpha  - rkind: the distribution parameter
   * debug  - logical, Optional: a debug flag with the default = `.false.` or no debug
   * Result - ikind: the result of the log distribution(alpha)

Public subroutines
- none

Public data
- none

# Use

```fortran
Use kind_parameters_mod
Use random_number_data_mod
Use log_distribution_data_mod
!
Integer(KIND=ikind)            :: ans
Real(KIND=rkind)               :: alpha
Type ( Random_Number_Data )    :: RND
Type ( Log_Distribution_Data ) :: LD
!
alpha = 3.4_rkind
ans = LD%Log_Distribution ( RND, alpha )
```

# Called Objects

- kind_parameters_mod
- random_number_data_mod

# Testing

No extra testing is needed.

# Left to do

- nothing
