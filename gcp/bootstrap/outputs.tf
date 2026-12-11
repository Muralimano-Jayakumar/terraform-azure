output "wif_provider" {
  value = google_iam_workload_identity_pool_provider.github.name
}
output "service_account" {
  value = google_service_account.deployer.email
}
output "tfstate_bucket" {
  value = google_storage_bucket.state.name
}
output "project_id" {
  value = var.project_id
}
output "region" {
  value = var.region
}
