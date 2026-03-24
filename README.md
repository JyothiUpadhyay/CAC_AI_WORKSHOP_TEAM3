# CAC_AI_WORKSHOP_TEAM3

## ABAP Function Module – Z_CHECK_MANDT_RFC

This repository contains the ABAP Function Module `Z_CHECK_MANDT_RFC`, which
wraps the standard SAP function module `TSE_CHECK_MANDT` for remote RFC calls.

### QA Checklist

| Check | Status | Notes |
|-------|--------|-------|
| No hardcoded values | ✅ | Literals `' '` and `'1'` replaced with named constants `lc_glt_default` / `lc_smode_single`; all values passed through the FM interface |
| Exception handling present | ✅ | All five `EXCEPTIONS` branches mapped to named `RAISE` statements; `sy-subrc` captured and evaluated; RFC error text surfaced via `lv_rfc_message` |
| Unit tests cover happy + edge cases | ✅ | Local test class `ltcl_z_check_mandt_rfc` covers: success path, non-zero `ev_rc`, system-failure mapping, and authority-error mapping |
| Compatible with declared SAP version | ✅ | Uses `CL_ABAP_UNIT_ASSERT` available from SAP Basis 7.40 SP08 (ECC 6.0 EhP7 / S/4HANA all releases) |
| Follows naming conventions | ✅ | Imports: `is_`/`iv_`, exports: `es_`/`ev_`, tables: `tt_`, locals: `lv_`/`lc_`, test class: `ltcl_` |
| No deprecated syntax used | ✅ | No `SELECT *`, no `MOVE … TO`, no obsolete `MESSAGE` forms; `TABLES` kept only where required by the called standard FM interface |
