# Terraform-based AWS infrastructure and cost optimization

Research companion and newly reconstructed infrastructure example. The historical research source files were not available for this repository; the Terraform here is a new educational implementation, not the original experiment.

## Research context

Gargi Verma, *Terraform-Based AWS Infrastructure Automation and Cost Optimization: An Experimental Evaluation*, IJSRCSEIT (2026). [Publication / DOI](https://doi.org/10.32628/CSEIT26124222).

The lab demonstrates repeatable infrastructure creation, resource tagging, restricted network access, encrypted storage, and cost comparison. The example uses a private VPC/subnet, isolated security group, opt-in EC2 and S3. No paid resources are provisioned by default. It does not reproduce the paper's measurements or provide cloud pricing guarantees.

## Run locally

```bash
python -m unittest
python compare.py 2000 1400
terraform init -backend=false
terraform validate
```

The sample cost inputs show the arithmetic for a 30% reduction, not fresh AWS measurements.

**Safety:** Do not run apply unless you have independently reviewed AWS charges, permissions, plan and cleanup. All resources require explicit opt-in (`enable_sandbox=true`). The isolated instance is not intended to host a publicly accessible application. Empty the example S3 bucket before destroying it if objects are added. Never commit terraform state, provider credentials or account-specific information.

## Validation

Python arithmetic tests were run locally. Terraform CLI and AWS were not available for live validation; the included CI workflow installs Terraform and runs static validation without applying resources.
