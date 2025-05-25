# Assignment 1
1. Run `terraform init` to download the aws modules
2. Create a `<env>.tfvars` file to configure the variables
3. Run `terraform apply -var-file=<env>.tfvars` to create the resources
4. Run `terraform destroy -var-file=<env>.tfvars` to tear down all resources