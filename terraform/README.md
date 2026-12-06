# Terraform example

Sets up what the [workflow](../.github/workflows/read-github-token.yaml) needs, with the
[Credvane provider](https://registry.terraform.io/providers/commitwisedev/credvane):

| Resource | What |
|---|---|
| `credvane_spec.github_read` | The spec `github-read`: a classic GitHub token with exactly the `repo` scope |
| `credvane_identity.ci` | The identity `examples-ci`, which holds the token |
| `credvane_workload_trust.from_github` | The trust policy `credvane-examples-main`: GitHub Actions tokens for one repository and branch, with the audience `<url>/w/<identity id>`, may read `github-read` as `examples-ci`. Tokens older than 10 minutes are refused |

Terraform never holds a credential value. After `apply`, add the GitHub token to the identity in the web app
(**People and workloads → Identities → examples-ci → Credentials**).

## Run it

You need an admin API key: **Site settings → API keys → Create**, with the `admin` scope.

```bash
cp terraform.tfvars.example terraform.tfvars   # then fill it in
export CREDVANE_API_KEY=cat_...                 # keep the key out of files
terraform init
terraform plan
terraform apply
terraform output identity                       # the CREDVANE_IDENTITY repository variable
```

| Variable | Meaning |
|---|---|
| `credvane_url` | Credvane's address, for example `https://credvane.example.com` |
| `github_repository` | The repository whose workflow reads the token, as `owner/name` |
| `github_ref` | The branch it must run on (default `refs/heads/main`) |

GitHub Actions is a shared issuer: anyone's workflow can get a token from it. The trust policy pins the `repository`
claim, so only this repository's workflow matches; Credvane refuses a policy on a shared issuer that does not pin the
repository or its owner. Pinning `ref` as well keeps branches other than `main` out.

`terraform destroy` removes the trust policy and deactivates the identity (identities are never deleted; creating one
with the same name reactivates it). A spec that a credential was added for cannot be deleted: set `archived = true` on
`credvane_spec.github_read` and apply instead.
