library(testthat)
library(hwpackage)

# Test run_kmeans with iris data
test_that("run_kmeans works with iris data", {
  data <- iris[, c("Sepal.Length", "Sepal.Width")]
  result <- run_kmeans(data, k = 3)
  expect_s3_class(result, "kmeans")
})

test_that("run_kmeans returns correct number of clusters", {
  data <- iris[, c("Sepal.Length", "Sepal.Width")]
  result <- run_kmeans(data, k = 3)
  expect_equal(length(unique(result$cluster)), 3)
})

test_that("run_kmeans works with different k values", {
  data <- iris[, c("Sepal.Length", "Sepal.Width")]
  result <- run_kmeans(data, k = 2)
  expect_equal(length(unique(result$cluster)), 2)
})

# Test plot_kmeans with iris data
test_that("plot_kmeans runs without error on iris data", {
  data <- iris[, c("Sepal.Length", "Sepal.Width")]
  result <- run_kmeans(data, k = 3)
  expect_silent(plot_kmeans(data, result))
})
