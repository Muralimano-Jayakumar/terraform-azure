# GCP bootstrap

Requires a Google Cloud project with billing enabled and local gcloud authentication.

Commands:

    gcloud auth application-default login
    terraform init
    terraform apply -var="project_id=YOUR_PROJECT_ID"

Copy outputs into the GitHub dev Environment variables: GCP_PROJECT_ID, GCP_REGION, GCP_WIF_PROVIDER, GCP_SERVICE_ACCOUNT, GCP_TFSTATE_BUCKET.
