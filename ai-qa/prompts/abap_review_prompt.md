# AI Prompt: ABAP Code Review

Use this prompt to ask an AI model to review SAP ABAP code for quality, correctness, and best practices.

---

## Prompt Template

```
You are an experienced SAP ABAP developer and code reviewer.

Please review the following ABAP {OBJECT_TYPE} and provide feedback on:

1. **Correctness** – Are there any logic errors or edge cases not handled?
2. **Performance** – Are there any SELECT statements or loops that could cause performance issues (e.g., SELECT inside a loop, missing indexes, missing WHERE conditions)?
3. **Security** – Are there any SQL injection risks or authorization check gaps?
4. **Maintainability** – Does the code follow clean code and ABAP Object-Oriented principles? Are there naming convention violations?
5. **Error handling** – Are exceptions raised and caught appropriately?
6. **Test coverage gaps** – What scenarios should be covered by ABAP Unit tests?

Here is the ABAP code:

{PASTE_ABAP_CODE_HERE}

For each issue found, please:
- Describe the problem
- Explain why it is an issue
- Suggest a concrete fix with a corrected code snippet
```

---

## Example Usage

Replace `{OBJECT_TYPE}` with one of:
- `class`
- `function module`
- `report`
- `method`

Replace `{PASTE_ABAP_CODE_HERE}` with the full source code from `abap/src/`.

---

## Follow-up Prompts

After the initial review, you can ask:

- `"Generate ABAP Unit test methods for all the gaps you identified in point 6."`
- `"Rewrite the validate_order method to also check that the customer exists in KNA1."`
- `"Show me how to add a BADI call after saving the order."`
