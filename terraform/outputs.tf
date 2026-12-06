output "identity" {
  description = "The identity's id: the CREDVANE_IDENTITY repository variable for the workflow."
  value       = credvane_identity.ci.id
}

output "audience" {
  description = "The audience the workflow asks GitHub for."
  value       = credvane_workload_trust.from_github.audience
}

output "spec" {
  description = "The spec key the workflow reads."
  value       = credvane_spec.github_read.key
}
