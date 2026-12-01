terraform {
  backend "s3" {
    bucket       = "nikhil-day20-tfstate-113903681860"
    key          = "day20/dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
