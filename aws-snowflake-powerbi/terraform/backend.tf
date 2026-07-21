terraform {
    backend "s3" {
        bucket      = "mhndra-terraform-state"
        key         = "infra_hr_employees/terraform.tfstate"
    }
}
