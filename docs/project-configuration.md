# Project Configuration

- project_name: agencia-propaganda-comida
- project_state: existing
- languages: shell
- frameworks: (none)
- package_managers: (none)
- automation_commands: (none)
- domains: shell
- capabilities: adopt-existing-project
- agents: amazonq, claude, cursor, gemini, openai-agents, policy:architecture-classification, policy:communication, policy:council, policy:credentials-operations, policy:design-standards, policy:domains-and-capabilities, policy:governance-precedence, policy:issue-automation, policy:privacy-compliance, policy:programmer, policy:reviewer, policy:security, policy:security-standards, windsurf
- selected_agent: (unset)
- integration_status: ok

## Providers

- manual: purpose=(unset), model=(unset), base_url=(unset), role=primary, mode=manual, credential_ref=(unset)

## Capability Ownership

- adopt-existing-project: shell

## Required Reading Used For Scope

- (none)

## Scope Summary

(unset)

## Notes

- detected 21 non-governance file(s); adoption flow should inspect before writing
- provider credentials stay outside project-config.json; use credential_ref only
