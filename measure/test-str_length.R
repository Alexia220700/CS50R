library(stringr)
library(testthat)

test_that("str_length() gives correct answers for alphabetical characters", {
  expect_equal(str_length("abcd"), 4)
  expect_equal(str_length("ABCDEF"), 6)
  expect_equal(str_length("AbcDeFG"), 7)
})

test_that("str_length return the expected output for non-alphabetical characters, such as whitespace, punctuation, or emoji", {
  expect_equal(str_length("@#$%&"), 5)
  expect_equal(str_length("abc@#$"), 6)
})

test_that("str_length return the expected output for special values such as NA, NaN, Inf, and -Inf", {
  expect_equal(str_length("NA"), 2)
  expect_equal(str_length("NaN"), 3)
  expect_equal(str_length("Inf"), 3)
  expect_equal(str_length("-Inf"), 4)
})

test_that("str_length return the expected output for vector inputs", {
  expect_equal(str_length(c("a", "b", "c")), c(1, 1, 1))
  expect_equal(str_length(c("#@", "bC", "D")), c(2, 2, 1))
})

source("script.R")
test_that("str_length return the expected output for a data frame", {
  expect_equal(str_length(file$Months), c(4, 4, 6, 9))
  })