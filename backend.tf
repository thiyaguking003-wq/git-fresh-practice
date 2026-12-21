terraform {
  backend "s3" {
    bucket       = "guvi-project03-tfstate-719084987780-20261221"
    key          = "project-03/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
