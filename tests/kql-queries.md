# Azure Storage Security Monitoring: KQL Queries



**Workspace:** `<your-log-analytics-workspace>`



**Table:** `StorageBlobLogs`



## 1. Recent Storage Activity



```kusto

StorageBlobLogs

| where TimeGenerated > ago(24h)

| project TimeGenerated, OperationName, StatusCode, AuthenticationType, CallerIpAddress, Uri

| order by TimeGenerated desc

```



## 2. Failed Storage Requests



```kusto

StorageBlobLogs

| where TimeGenerated > ago(24h)

| where toint(StatusCode) >= 400

| project TimeGenerated, OperationName, StatusCode, AuthenticationType, CallerIpAddress, Uri

| order by TimeGenerated desc

```



## 3. Successful Blob Write Operations



```kusto

StorageBlobLogs

| where TimeGenerated > ago(24h)

| where OperationName in ('PutBlob', 'PutBlock', 'PutBlockList')

| project TimeGenerated, OperationName, StatusCode, AuthenticationType, CallerIpAddress, Uri

| order by TimeGenerated desc

```



## 4. OAuth Authentication Activity



```kusto

StorageBlobLogs

| where TimeGenerated > ago(24h)

| where AuthenticationType == 'OAuth'

| summarize RequestCount = count() by OperationName, CallerIpAddress

| order by RequestCount desc

```



## 5. Activity by Source IP



```kusto

StorageBlobLogs

| where TimeGenerated > ago(24h)

| summarize RequestCount = count(), Operations = make_set(OperationName) by CallerIpAddress

| order by RequestCount desc

```



## Validation Results



- Blob upload: `PutBlob`, HTTP 201, OAuth.

- Blob download: `GetBlob`, HTTP 206, OAuth.

- Failed-request query: No matching events returned during validation.

- Diagnostic settings: `StorageRead`, `StorageWrite` and `StorageDelete` enabled.

- Log destination: A dedicated Log Analytics workspace.
