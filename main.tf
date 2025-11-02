
# Development environment

module "dev-infra" {
  source         = "./infra-app"
  env            = "dev"
  bucket_name    = "infra-app-buckett-cmane"
  instance_count = 1
  instance_type  = "t2.micro"
  ec2_ami_id     = "ami-01760eea5c574eb86"
  hash_key       = "studentID"
}


# Staging environment

module "stg-infra" {
  source         = "./infra-app"
  env            = "staging"
  bucket_name    = "infra-app-buckett-cmane"
  instance_count = 1
  instance_type  = "t2.small"
  ec2_ami_id     = "ami-01760eea5c574eb86"
  hash_key       = "studentID"
}


# Production environment

module "prod-infra" {
  source         = "./infra-app"
  env            = "prod"
  bucket_name    = "infra-app-buckett-cmane"
  instance_count = 2
  instance_type  = "t2.medium"
  ec2_ami_id     = "ami-01760eea5c574eb86"
  hash_key       = "studentID"
}
