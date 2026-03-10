# State Backup Procedure

This project uses the local backend for Terraform state management.

## State Files

Each Terraform workspace maintains its own state file metadata under the local Terraform working directory.

## Backup Procedure

1. Run `terraform workspace list` to confirm the active workspaces.
2. Back up the root Terraform directory before major infrastructure changes.
3. Keep a copy of:
   - `terraform.tfstate`
   - `terraform.tfstate.backup`
   - `.terraform/`
4. Create timestamped backup folders before destructive changes.

## Notes

Because this project uses a local backend, state locking is limited compared with remote backends. To reduce risk, changes should be applied by one user at a time.