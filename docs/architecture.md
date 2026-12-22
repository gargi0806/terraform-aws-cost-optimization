# Infrastructure architecture and cost-control notes

This is the new educational research companion, not the original experimental Terraform files.

```mermaid
flowchart TD
    T[Terraform configuration] --> O{Explicit sandbox opt-in?}
    O -->|No - default| N[No cloud resources planned by configuration]
    O -->|Yes| V[AWS VPC 10.20.0.0/16]
    V --> S[Private subnet 10.20.1.0/24]
    S --> E[Optional t3.micro EC2]
    V --> G[Security group: no inbound or outbound rules]
    G --> E
    T --> B[Optional private S3 bucket]
    B --> P[Block public access]
```

## Implementation map

| File | Purpose |
| --- | --- |
| `main.tf` | AWS provider, opt-in VPC, subnet, security group, EC2 and private S3 configuration |
| `terraform.tfvars.example` | Safe sample inputs with sandbox disabled |
| `compare.py` | Cost reduction arithmetic |
| `test_compare.py` | Unit tests for comparison cases |
| `.github/workflows/validate.yml` | Python tests and Terraform static validation |

EC2 uses an encrypted gp3 root volume and IMDSv2. The instance does not have a public IP, public ingress, or a configured internet gateway. The bucket has public access blocking. The provider attaches project, environment and management tags.

## Research comparison

Use like-for-like baseline and optimized cost totals from the same accounting window, service scope, currency and billing treatment. For the illustrative inputs 2,000 and 1,400:

```bash
python compare.py 2000 1400
```

The calculation yields a 30% reduction. This is example arithmetic, not measured savings from this repository or an AWS estimate. The historical research publication is linked in the README.

## Safe review sequence

1. Run Python tests, Terraform initialization without a backend, and Terraform validation.
2. Keep `enable_sandbox=false` unless an authorized sandbox and reviewed cost budget exist.
3. If reviewing a deployment plan, use your own limited AWS credentials and inspect every resource. No access keys should appear in configuration or commits.
4. If resources are ever created, track charges, inspect volumes and stored objects, and remove resources when the exercise ends. Treat budgets as alerts, not spending caps.
5. Record actual dates, prices, usage and assumptions if performing a new cost experiment. Do not present illustrative inputs as observed results.

[Verified GitHub Actions run](https://github.com/gargi0806/terraform-aws-cost-optimization/actions/runs/51146266006) completed successfully; no AWS account deployment was performed.
