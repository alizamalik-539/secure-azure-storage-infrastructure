
targetScope = 'resourceGroup'

@description('Name of the temporary insecure test storage account')
param storageName string = 'secazuraldenytest01'

@description('Azure region')
param location string = 'indiasouthcentral'

resource insecureStorage 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageName
  location: location
  kind: 'StorageV2'
  sku: {
    name: 'Standard_LRS'
  }
  properties: {
    allowBlobPublicAccess: true
    supportsHttpsTrafficOnly: false
    minimumTlsVersion: 'TLS1_0'
  }
}
