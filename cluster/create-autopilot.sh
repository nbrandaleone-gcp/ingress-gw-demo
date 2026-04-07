# Create and destroy GKE autopilot cluster

## Create cluster
gcloud container clusters create-auto "gke-ap" \
--project "testing-355714" \
--region "us-central1" \
--release-channel "rapid" \
--enable-ip-access \
--no-enable-google-cloud-access \
--network "projects/testing-355714/global/networks/default" \
--subnetwork "projects/testing-355714/regions/us-central1/subnetworks/default" \
--cluster-ipv4-cidr "/17" \
--binauthz-evaluation-mode=DISABLED

## Delete cluster
gcloud container clusters delete gke-ap --region us-central1
