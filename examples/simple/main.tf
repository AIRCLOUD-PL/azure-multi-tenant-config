# Simple example of module usage
module "example" {
  source = "../.."

  environment  = "dev"
  project_name = "sample-app"
}
