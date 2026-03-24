# AI Prompt: SAP Bug Root-Cause Analysis

Use this prompt to ask an AI model to analyze SAP error messages, short dumps, and system logs.

---

## Short Dump Analysis Prompt

```
You are an experienced SAP Basis consultant and ABAP developer.

I have the following SAP short dump (runtime error). Please analyze it and provide:

1. **Root cause** – What is the exact cause of the error?
2. **Stack trace interpretation** – Explain the relevant lines in the stack trace
3. **Affected code** – Which ABAP objects are involved?
4. **Fix recommendation** – Provide a concrete code fix or configuration change
5. **Prevention** – How can this type of error be prevented in future development?

Short dump details:
---
Runtime Error: {RUNTIME_ERROR_NAME}
Exception: {EXCEPTION_CLASS}
Date / Time: {DATE_TIME}

Short text: {SHORT_TEXT}

Long text:
{LONG_TEXT}

Stack trace:
{STACK_TRACE}
---
```

---

## OData / UI5 Error Analysis Prompt

```
You are an expert SAP UI5 and OData developer.

I am receiving the following error in my SAP UI5 application.
Please analyze the error and provide:

1. **Root cause** – What is causing this error?
2. **Client vs. server side** – Is this a UI5 front-end issue or a backend OData/ABAP issue?
3. **Reproduction steps** – What sequence of actions likely triggers this error?
4. **Fix recommendation** – Concrete steps to resolve the issue
5. **Test case** – Suggest a QUnit or OPA5 test that would catch this error in the future

Error details:
---
HTTP Status: {HTTP_STATUS}
OData Error Message: {ODATA_ERROR_MESSAGE}
Browser Console Errors:
{BROWSER_CONSOLE_ERRORS}

UI5 Version: {UI5_VERSION}
Affected Component: {COMPONENT_NAME}
---
```

---

## Log Analysis Prompt

```
You are an expert SAP developer and systems analyst.

Analyze the following SAP system log (SM21 / SLG1) entries and identify:

1. **Error pattern** – Are there recurring errors? What is the pattern?
2. **Affected objects** – Which SAP objects, transactions, or users are involved?
3. **Timeline** – When did the problem start? Is it intermittent or constant?
4. **Impact** – What business processes are affected?
5. **Recommended actions** – Prioritized list of steps to investigate and fix

Log entries:
{PASTE_LOG_ENTRIES_HERE}
```
