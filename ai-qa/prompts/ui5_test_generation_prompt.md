# AI Prompt: SAP UI5 Test Generation

Use this prompt to ask an AI model to generate QUnit unit tests and OPA5 integration tests for SAP UI5 controllers and views.

---

## QUnit Unit Test Generation Prompt

```
You are an expert SAP UI5 developer and QA engineer.

I need QUnit unit tests for the following SAP UI5 controller.
The application uses SAP UI5 version {UI5_VERSION} and follows the MVC pattern.

Controller code:
{PASTE_CONTROLLER_CODE_HERE}

Please generate QUnit tests that:
1. Cover all public methods of the controller
2. Use sinon stubs/spies for SAP UI5 framework dependencies (models, routing, message toast)
3. Include both happy-path and negative test cases
4. Follow the SAP UI5 QUnit testing best practices (module/beforeEach/afterEach structure)
5. Add descriptive test names that explain WHAT is being tested and WHAT result is expected

Output the test file ready to be placed in test/unit/controller/.
```

---

## OPA5 Integration Test Generation Prompt

```
You are an expert SAP UI5 developer and QA engineer.

I need OPA5 integration tests for the following SAP UI5 view and scenario.

View XML:
{PASTE_VIEW_XML_HERE}

User story / scenario to test:
{DESCRIBE_SCENARIO_HERE}

Please generate:
1. A Page Object file (Opa5.createPageObjects) with relevant actions and assertions
2. A Journey file (opaTest calls) that covers the scenario end-to-end
3. Use SAP UI5 OPA5 best practices (Page Object Pattern, meaningful error messages)
4. Add comments explaining each action and assertion

Output both files, ready to be placed in test/integration/.
```

---

## Example Scenarios

Replace `{DESCRIBE_SCENARIO_HERE}` with:

- `"User opens the app and sees a table with 5 open orders. User searches for order 0000012345 and sees 1 result."`
- `"User clicks on an order row and is navigated to the detail page showing full order information."`
- `"User filters by age bucket '> 90 days' and only sees overdue orders highlighted in red."`
