terraform {
  backend "s3" {
    bucket       = "guvi-project03-tfstate-1797750128"
    key          = "project-03/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
