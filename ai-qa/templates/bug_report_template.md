# Bug Report Template

> Copy this template for each defect found during QA. Fill in all sections.

---

## Bug Report: {BUG-ID}

| Field | Value |
|-------|-------|
| **ID** | BUG-{NUMBER} |
| **Title** | {Short descriptive title of the bug} |
| **Ticket / Story** | {Jira / SAP ticket number} |
| **Severity** | ☐ Critical  ☐ High  ☐ Medium  ☐ Low |
| **Priority** | ☐ Critical  ☐ High  ☐ Medium  ☐ Low |
| **Status** | ☐ Open  ☐ In Progress  ☐ Fixed  ☐ Closed  ☐ Won't Fix |
| **Module** | ☐ ABAP  ☐ UI5  ☐ OData  ☐ Integration |
| **Reported By** | {Name} |
| **Date Reported** | {YYYY-MM-DD} |
| **Assigned To** | {Name} |
| **AI-Assisted Analysis** | ☐ Yes  ☐ No |

---

### Summary

{One-line description of the bug.}

---

### Environment

| Parameter | Value |
|-----------|-------|
| SAP Release | {e.g., S/4HANA 2023} |
| UI5 Version | {e.g., 1.108.10} |
| Browser | {e.g., Chrome 120} |
| System / Client | {e.g., DEV / 100} |
| Transport | {e.g., DEVK900123} |

---

### Steps to Reproduce

1. {Step 1}
2. {Step 2}
3. {Step 3}

---

### Expected Behavior

{Describe what should happen.}

---

### Actual Behavior

{Describe what actually happens.}

---

### Error Details

```
{Paste error message, short dump text, or browser console output here}
```

---

### Root Cause Analysis

> Fill in after investigation (AI prompt from `ai-qa/prompts/bug_analysis_prompt.md` can help)

{Describe the root cause of the bug.}

---

### Fix Description

{Describe the fix that was applied or proposed.}

---

### Test Coverage

- [ ] ABAP Unit test added / updated for this fix
- [ ] UI5 QUnit test added / updated
- [ ] OPA5 regression test added
- [ ] Manual regression test performed

---

### Attachments

- {Screenshot 1}
- {Log file or short dump export}

---

### Resolution Notes

{Any additional notes for future reference.}
