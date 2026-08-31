# Lunar calendar fixture provenance

This repository uses `test/fixtures/lunar_oracle_v1.json` only as a versioned
test oracle. It is not a runtime dependency and it is not source data for user
events.

- Oracle: `https://github.com/hungtrd/amlich`
- Pinned commit: `7bc9ffa63e61564c4f9e7ad727fe70cc278250a1`
- License: MIT; the complete notice is in `THIRD_PARTY_NOTICES.md`.
- Time-zone input in each fixture solar tuple: UTC+7, matching
  `Asia/Ho_Chi_Minh` for the supported MVP calendar range.
- Fixture SHA-256:
  `0539B99045E9D895CED01ABC6860EDF33C8DB7777168D596A0835CAD141772AB`
- Fixture coverage: 5,000 conversion cases spanning 1950 through 2099.

The fixture is suitable for internal development and beta verification only.
Before a public release, calendar output must additionally be approved against
an authoritative Vietnamese calendar source with explicit redistribution rights.
