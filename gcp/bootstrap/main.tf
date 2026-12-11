resource "google_project_service" "iam" {
  project = var.project_id
  service = "iam.googleapis.com"
}
resource "google_project_service" "iam_credentials" {
  project = var.project_id
  service = "iamcredentials.googleapis.com"
}
resource "google_project_service" "sts" {
  project = var.project_id
  service = "sts.googleapis.com"
}
resource "google_project_service" "storage" {
  project = var.project_id
  service = "storage.googleapis.com"
}
resource "google_storage_bucket" "state" {
  name                        = "${var.project_id}-terraform-state"
  location                    = var.region
  uniform_bucket_level_access = true
  versioning { enabled = true }
  depends_on = [google_project_service.storage]
}
resource "google_iam_workload_identity_pool" "github" {
  workload_identity_pool_id = "github-pool"
  display_name              = "GitHub Actions"
  depends_on                = [google_project_service.iam]
}
resource "google_iam_workload_identity_pool_provider" "github" {
  workload_identity_pool_id          = google_iam_workload_identity_pool.github.workload_identity_pool_id
  workload_identity_pool_provider_id = "github-provider"
  display_name                       = "GitHub Actions provider"
  attribute_mapping = {
    "google.subject"       = "assertion.sub"
    "attribute.repository" = "assertion.repository"
    "attribute.ref"        = "assertion.ref"
  }
  attribute_condition = "assertion.repository == 'Muralimano-Jayakumar/terraform-azure' && assertion.ref == 'refs/heads/gcp-free-tier'"
  oidc { issuer_uri = "https://token.actions.githubusercontent.com" }
  depends_on = [google_project_service.sts]
}
resource "google_service_account" "deployer" {
  account_id   = "github-deployer"
  display_name = "GitHub Actions deployer"
  depends_on   = [google_project_service.iam]
}
resource "google_project_iam_member" "roles" {
  for_each = toset(["roles/run.admin", "roles/artifactregistry.admin", "roles/storage.admin", "roles/serviceusage.serviceUsageAdmin"])
  project = var.project_id
  role    = each.value
  member  = "serviceAccount:${google_service_account.deployer.email}"
}
resource "google_service_account_iam_member" "federated" {
  service_account_id = google_service_account.deployer.name
  role               = "roles/iam.workloadIdentityUser"
  member             = "principalSet://iam.googleapis.com/${google_iam_workload_identity_pool.github.name}/attribute.repository/Muralimano-Jayakumar/terraform-azure"
}
