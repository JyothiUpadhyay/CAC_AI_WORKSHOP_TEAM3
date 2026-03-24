# Test Case Template

> Copy this template for each test case. Fill in all sections.

---

## Test Case: {TC-ID}

| Field | Value |
|-------|-------|
| **ID** | TC-{NUMBER} |
| **Title** | {Short descriptive title} |
| **Ticket / Story** | {Jira / SAP ticket number} |
| **Module** | ☐ ABAP  ☐ UI5  ☐ OData  ☐ Integration |
| **Type** | ☐ Unit  ☐ Integration  ☐ E2E  ☐ Regression |
| **Priority** | ☐ Critical  ☐ High  ☐ Medium  ☐ Low |
| **Status** | ☐ Draft  ☐ Ready  ☐ Executed  ☐ Passed  ☐ Failed |
| **Author** | {Name} |
| **Date** | {YYYY-MM-DD} |
| **AI-Assisted** | ☐ Yes  ☐ No |

---

### Objective

{Describe what this test case verifies in 1–2 sentences.}

---

### Pre-conditions

- {Pre-condition 1 – e.g., SAP system is available}
- {Pre-condition 2 – e.g., Test user with role Z_WORKSHOP_USER exists}
- {Pre-condition 3 – e.g., Test data is loaded (order 0000012345 exists)}

---

### Test Steps

| # | Action | Expected Result |
|---|--------|----------------|
| 1 | {Action description} | {Expected outcome} |
| 2 | {Action description} | {Expected outcome} |
| 3 | {Action description} | {Expected outcome} |

---

### Test Data

| Field | Value |
|-------|-------|
| Order ID | {e.g., 0000012345} |
| Customer | {e.g., 0000100001} |
| Amount | {e.g., 500.00 EUR} |

---

### Acceptance Criteria

- [ ] {Criterion 1}
- [ ] {Criterion 2}
- [ ] {Criterion 3}

---

### Actual Result

> Fill in after execution

{Describe what actually happened.}

---

### Pass / Fail

☐ **Pass**  ☐ **Fail**  ☐ **Blocked**

**Defect reference (if failed):** {BUG-ID or leave blank}

---

### Notes / Observations

{Any additional notes, screenshots, or links.}
