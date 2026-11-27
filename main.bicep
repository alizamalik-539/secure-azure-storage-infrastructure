
@description('Storage Account name')
param storageName string

@description('Azure deployment region')
param location string = resourceGroup().location

@description('Microsoft Entra ID user object ID')
param principalId string

@description('Authorized IPv4 addresses for Storage Account access')
param allowedIpRules array = []

@description('Log Analytics Workspace name')
param workspaceName string = 'law-secure-storage-dev'

@description('Log retention period in days')
param retentionInDays int = 30

module storage './modules/storage.bicep' = {
  name: 'storageDeployment'
  params: {
    storageName: storageName
    location: location
    allowedIpRules: allowedIpRules
  }
}

module rbac './modules/rbac.bicep' = {
  name: 'rbacDeployment'
  scope: resourceGroup()
  params: {
    storageName: storageName
    principalId: principalId
  }
  dependsOn: [
    storage
  ]
}

module monitoring './modules/monitoring.bicep' = {
  name: 'monitoringDeployment'
  params: {
    workspaceName: workspaceName
    location: location
    retentionInDays: retentionInDays
    storageName: storageName
  }
}
