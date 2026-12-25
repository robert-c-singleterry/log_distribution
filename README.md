# Description

This project impliments the algorithm in "Efficient Generation of Logarithmically Distributed Psudo-ransom Variables" by A.W. Kemp, 1981.  The single input can be anything.  The answer is an integer.  The psuedo-random number generator from the my_random_number project is used.

# Objects Created

Objects created
- Log_Distribution_Data

Public functions
- set_Log_Distribution_Seed ( Seed )
   * Seed   - ikind: the seed for the RND values
   * Result - logical: .true. if successful, .false. if failed

Public pure functions
- Log_Distribution ( Alpha, index )
   * Alpha  - rkind: the distribution parameter
   * index  - ikind: a loop index if in a loop, 1 if not
   * Result - ikind: the result of the log distribution(alpha)

Public subroutines
- none

Public data
- none

# Use

```fortran
Use kind_parameters_mod
Use log_distribution_data_mod
!
Integer(KIND=ikind)            :: i, ans, seed
Real(KIND=rkind)               :: alpha
Type ( Log_Distribution_Data ) :: LD
!
seed = 123456789_ikind
If ( .not. LD%set_Log_distriubtion_Seed ( seed ) ) Error Stop "set_Seed failed"
!
alpha = 3.4_rkind
ans = LD%Log_Distribution ( alpha, 1_ikind )
!
Do i = 1, 1000_ikind
   ans = LD%Log_Distribution ( alpha, i )
End Do
```

# Called Objects

- kind_parameters_mod
- random_number_data_mod

# Testing

No extra testing is needed.

# Left to do

1. GPU ultization
2. Coarray utilization
3. lfortran errors, gfortran can't handle do concurrent default ( none )
4. flang can't handle real128
