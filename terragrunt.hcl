remote_state {
  backend = "s3"
  config = {
    bucket         = "myterraform-statefiles-aws-eks"
    key            = "${path_relative_to_include()}/terraform.tfstate"
    region         = "ap-southeast-2"
    encrypt        = true
  }
}

locals {
  region = "ap-southeast-2"
}
