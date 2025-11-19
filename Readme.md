terraform workspace select dev
terraform apply -var-file="config/dev.tfvars"

terraform workspace select prod
terraform apply -var-file="config/prod.tfvars"
d