provider "aws" {
  region = "us-east-1"
}

module "website" {
  source = "./modules/website"
  bucket_name = "s3-terraform-dev4321"
}

module "website_prod" {
  source = "./modules/website"
  bucket_name = "s3-terraform-prod4321"
}

output "dev_website_url" {
  description = "Public URL for the Dev Environment"
  value       = module.website.website_url # Fill this in!
}

output "prod_website_url" {
  description = "Public URL for the Prod Environment"
  value       = module.website_prod.website_url # Fill this in!
}