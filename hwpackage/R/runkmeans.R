#' Run K-Means Clustering
#' @param data A numeric data frame
#' @param k Number of clusters
#' @return A kmeans object
#' @export
run_kmeans <- function(data, k) {
  kmeans(data, centers = k)
}
