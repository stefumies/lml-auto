# Infra

Terraform is used to handle the infrastructure in Google Cloud.

### Getting started

Follow the instructions to install terraform. https://developer.hashicorp.com/terraform

### How to

- If you want to create an environment from scratch take a look at the [./tf-egg.sh](./tf-egg.sh) script. It has to be executed before running terraform.

- Make sure you are logged in before running the script (`gcloud auth application-default login`).

- If you want to push images locally, configure docker by running `gcloud auth configure-docker [ZONE]-docker.pkg.dev`.


### Notes

We are using the URL provided by cloud run for the api and shopify app. To see the URL: Go to Google Cloud console -> Cloud Run -> Open the service.