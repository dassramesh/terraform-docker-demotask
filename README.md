TERRAFORM DOCKER TASK

This project shows how to use **Terraform** with the **Docker provider** to run an `nginx` container locally.

1. Steps
- Initialize: 'terraform init'
- Plan: 'terraform plan'
- Apply: 'terraform apply -auto-approve'
- Verify at: [http://localhost:8080](http://localhost:8080)
- Destroy: 'terraform destroy -auto-approve'

2. Files
- `main.tf` → Terraform config  
- `.gitignore` → ignore state/log files  
- `*.log` → execution logs  

3. Result
`nginx` container runs on port **8080**, managed fully by Terraform.

4. Screenshots of Result.
