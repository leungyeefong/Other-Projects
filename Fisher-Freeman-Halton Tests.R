# Table 1
tab1 <- matrix(c(
  3, 14,  4,  5,
  11,  8, 23, 19,
  9, 10, 17, 17), 
  nrow = 3, byrow = TRUE)

# Table 2
tab2 <- matrix(c(
  0, 10,  2,  0,
  3,  2, 12,  9,
  6,  4,  4,  7), 
  nrow = 3, byrow = TRUE)


# Based on the provided method
install.packages("contingencytables")
library(contingencytables)


# Fisher–Freeman–Halton asymptotic test
FisherFreemanHalton_asymptotic_test_rxc(tab1)
FisherFreemanHalton_asymptotic_test_rxc(tab2)

# Fisher-Freeman-Halton asymptotic test: P = 0.0155, T = 15.696 (df=6)
# Fisher-Freeman-Halton asymptotic test: P = 0.0002, T = 25.989 (df=6)



# Exact Fisher–Freeman–Halton test
# Used because it does not rely on large-sample approximation
install.packages("rcompanion")
library(rcompanion)

# Fisher–Freeman–Halton exact test (two-sided)
fisher.test(tab1)
fisher.test(tab2)

# data:  tab1
# p-value = 0.01367
# alternative hypothesis: two.sided

# data:  tab2
# p-value = 6.099e-05
# alternative hypothesis: two.sided
