/// Contract, fixture and generator fingerprints for the sdk_lab.
///
/// Single place to update when refreshing the lab contract or the shared
/// cross-SDK fixture. The values are asserted by
/// `test/contract_source_fingerprint_test.dart` and
/// `test/fixture_fingerprint_test.dart`.
library;

/// Version of `fixtures/cross-sdk-vectors.json` this lab was written against.
const int supportedFixtureVersion = 5;

/// SHA-256 (lowercase hex) of the repository-root `fixtures/cross-sdk-vectors.json`.
///
/// The file is shared byte-identically by tkwf-tsclient / tkwf-dart-client /
/// tkwf-arkts-client; this constant only pins the copy used by this repository
/// (three-repo identity is enforced by the lockstep commits, not here).
const String crossSdkFixtureSha256 =
    'b71508cc3a68c3db7c6f25dcd723bd9a225bafcfcb4a443d43d7e6de1f69729c';

/// Raw-byte SHA-256 of each contract source file in `fixtures/contract/`.
const Map<String, String> contractSourceSha256 = <String, String>{
  'schema.graphql':
      '3df9b30303c3990a7be296295d553430fee96880abd2a1e3c2be976745436827',
  'api-contract.json':
      '1b1b744c5b71737a071b4c90449a075299f6acc3d8e3080889fdd57d3fbe6557',
  'error-codes.json':
      '24affaffddd2f5f3b957c79dcd8e703f1d873a3622f08064e2ab9463dd668d41',
  'tkwf-codegen.json':
      '08aa6f936afdcd5d455f8ac6db029a923da33affc2b047fc93a622f45f711ed9',
};

/// Raw-byte SHA-256 of `fixtures/contract/contract.ir.json`.
const String contractIrSha256 =
    '907ea6d7840e7316b4ccf309982a818c7a2aa83a15b13533db6786ddbd7b6e16';

/// `manifest.sourceHashes` recorded by the extractor inside the IR.
///
/// `schema` is the raw-text hash; `apiContract` / `errorCodes` / `config` are
/// canonical-JSON hashes. Dart must not recompute the latter (that would
/// duplicate extractor rules); it only pins the recorded values so that
/// "source edited but IR not re-extracted" and "IR re-extracted but constants
/// not updated" both fail.
const Map<String, String> contractIrSourceHashes = <String, String>{
  'schema':
      'sha256:3df9b30303c3990a7be296295d553430fee96880abd2a1e3c2be976745436827',
  'apiContract':
      'sha256:cf8df11a8cac6d7c5600f1d0f292ae00d263e7729d9bb41ca5d9851eb599e2f7',
  'errorCodes':
      'sha256:9708c17ca40941f4241a68da9a02b0d836f8eb8b8ce6963bfd91ad9b291675fc',
  'config':
      'sha256:44ecd8d7203af76dadacc7fdacf0ee3935ff3aba3fb79f82ae4ac1fd71eed6ff',
};

/// `schemaHash` / `contractHash` recorded in the generated files' headers.
const String contractSchemaHash =
    'sha256:3df9b30303c3990a7be296295d553430fee96880abd2a1e3c2be976745436827';
const String contractHash =
    'sha256:d6ac02997acfeac5fb7934426579ade9845f1581abc2511f1b5547e1e24a6ec7';
const String contractGenerator = 'tkwf_dart_codegen v0.1.0';
