
@description('Name of the Azure Storage Account')
param storageName string

@description('Azure region where the Storage Account will be deployed')
param location string = resourceGroup().location

@description('Authorized IPv4 addresses for Storage Account access')
param allowedIpRules array = []

resource storageAccount 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageName
  location: location
  kind: 'StorageV2'
  sku: {
    name: 'Standard_LRS'
  }

  properties: {
    allowBlobPublicAccess: false
    allowSharedKeyAccess: false
    defaultToOAuthAuthentication: true
    supportsHttpsTrafficOnly: true
    minimumTlsVersion: 'TLS1_2'
    publicNetworkAccess: 'Enabled'

    networkAcls: {
      defaultAction: 'Deny'
      bypass: 'AzureServices'
      ipRules: allowedIpRules
      virtualNetworkRules: []
    }
  }
}

resource blobServices 'Microsoft.Storage/storageAccounts/blobServices@2023-05-01' = {
  parent: storageAccount
  name: 'default'
  properties: {
    isVersioningEnabled: true

    deleteRetentionPolicy: {
      enabled: true
      days: 7
      allowPermanentDelete: false
    }

    containerDeleteRetentionPolicy: {
      enabled: true
      days: 7
    }
  }
}
