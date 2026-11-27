
targetScope = 'resourceGroup'

@description('Public blob access policy definition ID')
param publicAccessPolicyId string = '4fa4b6c0-31ca-4c0d-b10d-24b96f62a751'

@description('HTTPS enforcement policy definition ID')
param httpsPolicyId string = '404c3081-a854-4457-ae30-26a93ef643f9'

@description('Minimum TLS policy definition ID')
param tlsPolicyId string = 'fe83a0eb-a853-422d-aac2-1bffd182c5d0'

resource publicAccessPolicy 'Microsoft.Authorization/policyAssignments@2022-06-01' = {
  name: 'deny-storage-public-access'
  properties: {
    displayName: 'Deny Storage Account Public Blob Access'
    description: 'Prevents Storage Accounts from allowing anonymous public blob access.'
    policyDefinitionId: tenantResourceId('Microsoft.Authorization/policyDefinitions', publicAccessPolicyId)
    parameters: {
      effect: {
        value: 'Deny'
      }
    }
  }
}

resource httpsPolicy 'Microsoft.Authorization/policyAssignments@2022-06-01' = {
  name: 'deny-storage-http'
  properties: {
    displayName: 'Deny Storage Accounts Without HTTPS'
    description: 'Requires secure transfer for Azure Storage Accounts.'
    policyDefinitionId: tenantResourceId('Microsoft.Authorization/policyDefinitions', httpsPolicyId)
    parameters: {
      effect: {
        value: 'Deny'
      }
    }
  }
}

resource tlsPolicy 'Microsoft.Authorization/policyAssignments@2022-06-01' = {
  name: 'deny-storage-weak-tls'
  properties: {
    displayName: 'Deny Storage Accounts With Weak TLS'
    description: 'Requires TLS 1.2 or higher for Azure Storage Accounts.'
    policyDefinitionId: tenantResourceId('Microsoft.Authorization/policyDefinitions', tlsPolicyId)
    parameters: {
      effect: {
        value: 'Deny'
      }
      minimumTlsVersion: {
        value: 'TLS1_2'
      }
    }
  }
}
