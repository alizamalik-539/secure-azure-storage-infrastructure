# Secure Azure Storage Infrastructure



A cloud security infrastructure project built with Azure Bicep to deploy and validate security controls for Azure Storage.



## Project Overview



This project demonstrates how to secure Azure Storage using Infrastructure as Code (IaC), identity-based access control, network restrictions, Azure Policy enforcement, and centralized security monitoring.



The implementation follows defense-in-depth and least-privilege principles.



## Architecture



The deployment is organized into three primary Bicep modules:



\- \*\*Storage Module:\*\* Configures secure Azure Storage settings.

\- \*\*RBAC Module:\*\* Assigns Microsoft Entra ID-based Storage Blob Data Contributor access.

\- \*\*Monitoring Module:\*\* Integrates storage monitoring with Azure Log Analytics.



A separate policy assignment template enforces Azure Storage security requirements.



## Security Controls



### Storage Security



\- Anonymous blob public access disabled.

\- Shared Key authentication disabled.

\- Microsoft Entra ID authentication configured.

\- HTTPS-only traffic enforced.

\- Minimum TLS version set to TLS 1.2.

\- Network access restricted using default-deny rules and IP allow rules.

\- Blob versioning enabled.

\- Blob soft delete enabled with seven-day retention.

\- Container soft delete enabled with seven-day retention.



### Identity and Access Management



\- Microsoft Entra ID-based authentication.

\- Storage Blob Data Contributor role assignment.

\- Role assignment scoped to the Storage Account.



### Azure Policy Enforcement



Three Deny policies are configured:



1\. Storage accounts must disallow public blob access.

2\. Secure transfer to storage accounts must be enabled.

3\. Storage accounts must enforce TLS 1.2 or higher.



### Monitoring and Logging



\- Azure Log Analytics integration.

\- Storage Blob diagnostic logging.

\- KQL queries for storage activity analysis.

\- Authentication and request activity investigation.

\- Monitoring of successful and failed storage operations.



## Repository Structure



```text

.

├── .github/

│   └── workflows/

├── evidence-public/

├── modules/

│   ├── monitoring.bicep

│   ├── rbac.bicep

│   └── storage.bicep

├── params/

│   └── dev.example.bicepparam

├── policy/

│   └── policy-assignment.bicep

├── tests/

│   ├── attack-tests.md

│   ├── insecure-demo.bicep

│   └── kql-queries.md

├── main.bicep

├── .gitignore

└── README.md

```



## Prerequisites



\- Microsoft Azure subscription.

\- Azure CLI.

\- Azure Bicep CLI.

\- Appropriate Azure permissions for resource deployment and role assignments.

\- Microsoft Entra ID user object ID.

\- Log Analytics permissions.



## Deployment



### 1. Authenticate with Azure



```powershell

az login

```



### 2. Select your subscription



```powershell

az account set --subscription "<YOUR\_SUBSCRIPTION\_ID>"

```



### 3. Create a resource group



```powershell

az group create `

&#x20; --name "<YOUR\_RESOURCE\_GROUP>" `

&#x20; --location "indiasouthcentral"

```



Use an Azure region permitted by your subscription.



### 4. Configure deployment parameters



Copy the example parameter file:



```powershell

Copy-Item .\\params\\dev.example.bicepparam .\\params\\dev.bicepparam

```



Configure your own:



\- Globally unique Storage Account name.

\- Azure deployment region.

\- Microsoft Entra ID user object ID.

\- Authorized IPv4 addresses.



The personal deployment parameter file is excluded from public Git commits.



### 5. Validate the Bicep template



```powershell

az bicep build --file .\\main.bicep

```



### 6. Deploy the infrastructure



```powershell

az deployment group create `

&#x20; --resource-group "<YOUR\_RESOURCE\_GROUP>" `

&#x20; --template-file .\\main.bicep `

&#x20; --parameters .\\params\\dev.bicepparam

```



### 7. Deploy Azure Policy assignments



The policy assignment template is maintained separately.



```powershell

az deployment group create `

&#x20; --resource-group "<YOUR\_RESOURCE\_GROUP>" `

&#x20; --template-file .\\policy\\policy-assignment.bicep

```



Policy deployment requires appropriate permissions at the target scope.



## Security Validation



The project includes validation scenarios for:



\- Anonymous blob access restrictions.

\- Shared Key authentication restrictions.

\- HTTP connection rejection.

\- HTTPS and TLS configuration.

\- RBAC role assignment and blob operations.

\- Azure Policy Deny enforcement.

\- Storage activity and authentication analysis through KQL.



See the `tests/` directory for test scenarios and queries.



## Evidence



Sanitized screenshots of implementation and security validation results are available in:



`evidence-public/`



Original evidence files and private deployment artifacts are intentionally excluded from the public repository.



## Important Security Notes



\- The insecure demonstration template in `tests/insecure-demo.bicep` intentionally configures weak storage security settings. It is intended only for isolated security testing.

\- Never commit Azure credentials, access keys, SAS tokens, personal deployment parameters, or sensitive identifiers.

\- Review resource permissions and network access rules before deploying in production.

\- This project is a demonstration and reference implementation, not a guarantee of complete cloud security.

\- The Storage Account public endpoint is enabled, but network ACLs restrict access. This configuration is not equivalent to private endpoint isolation.



## Technologies



\- Microsoft Azure

\- Azure Storage

\- Azure Bicep

\- Microsoft Entra ID

\- Azure RBAC

\- Azure Policy

\- Azure Monitor

\- Log Analytics

\- Kusto Query Language (KQL)

\- PowerShell

\- Git and GitHub



## Project Focus



Infrastructure as Code, cloud security hardening, identity and access management, network security, policy enforcement, and security monitoring.



\---



\*\*Author:\*\* Aliza Malik



\*\*Project:\*\* Secure Azure Storage Infrastructure
