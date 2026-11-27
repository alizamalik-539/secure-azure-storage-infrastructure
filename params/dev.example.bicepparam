
using '../main.bicep'

@description('Example Storage Account name. Replace with your own globally unique name.')
param storageName = 'stsecurestorageexample01'

@description('Azure region permitted by your subscription.')
param location = 'indiasouthcentral'

@description('Replace with your Microsoft Entra ID user object ID.')
param principalId = '00000000-0000-0000-0000-000000000000'

@description('Add authorized IPv4 addresses before deployment.')
param allowedIpRules = []
