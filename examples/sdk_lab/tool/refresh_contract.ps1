# Requires -Version 7.0
# Regenerates the sdk_lab contract IR and Dart contract files.
# Run from examples/sdk_lab. Requires a built tkwf-tsclient CLI.
$ErrorActionPreference = 'Stop'

$cli = $env:TKWF_TSCLIENT_CLI
if ([string]::IsNullOrWhiteSpace($cli) -or -not (Test-Path -LiteralPath $cli)) {
    throw "TKWF_TSCLIENT_CLI 未设置或文件不存在（指向 tkwf-tsclient/dist/cli/tkwf-contract.js）。"
}

node $cli extract `
    --schema fixtures/contract/schema.graphql `
    --api-contract fixtures/contract/api-contract.json `
    --error-codes fixtures/contract/error-codes.json `
    --config fixtures/contract/tkwf-codegen.json `
    --domain merchant `
    --out fixtures/contract/contract.ir.json
if ($LASTEXITCODE -ne 0) { throw "contract extract 失败（exit $LASTEXITCODE）" }

Push-Location ..\..\packages\tkwf_dart_client
try {
    dart run tkwf_dart_client:codegen `
        --ir ..\..\examples\sdk_lab\fixtures\contract\contract.ir.json `
        --out ..\..\examples\sdk_lab\lib\contract
    if ($LASTEXITCODE -ne 0) { throw "Dart codegen 失败（exit $LASTEXITCODE）" }
}
finally {
    Pop-Location
}

Write-Host "契约已刷新。下一步：更新 fixtures/contract/PROVENANCE.md 与 lib/lab/lab_fixture_meta.dart 中的哈希常量，然后运行 flutter test。" -ForegroundColor Yellow
