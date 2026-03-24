# CAC AI Workshop – Team 3: AI-Assisted QA for SAP ABAP/UI5

A workshop repository demonstrating how **Generative AI** can accelerate the Quality Assurance process for SAP ABAP and SAP UI5 development tickets.

## 🎯 Purpose

This repository provides a hands-on environment for exploring AI usage in:

- **Code review** of ABAP classes, function modules, and reports
- **Test generation** for SAP UI5 applications (OPA5 / QUnit)
- **Bug analysis** from SAP system logs and short dumps
- **Test case documentation** aligned with SAP Fiori / ABAP best practices

## 📁 Repository Structure

```
├── abap/                        # SAP ABAP sample source code
│   ├── src/                     # Production ABAP objects
│   └── tests/                   # ABAP Unit tests
├── ui5/                         # SAP UI5 sample application
│   ├── webapp/                  # Application sources
│   └── test/                    # QUnit & OPA5 tests
├── ai-qa/                       # AI-assisted QA resources
│   ├── prompts/                 # Reusable AI prompts
│   └── templates/               # QA document templates
└── .github/workflows/           # CI/CD pipeline definitions
```

## 🚀 Getting Started

### Prerequisites

- Node.js >= 16 (for UI5 tooling)
- SAP BTP account or SAP S/4HANA system (for ABAP)
- Access to an AI model (GitHub Copilot, ChatGPT, or similar)

### UI5 Application

```bash
cd ui5
npm install
npm start        # Start local development server
npm test         # Run QUnit + OPA5 tests
```

### ABAP Objects

The `abap/src` folder contains ABAP source files compatible with **abapGit**. Import them into your SAP system using abapGit.

## 🤖 AI-Assisted QA Workflow

1. **Pick a ticket** – grab a Jira/SAP ticket with ABAP or UI5 changes
2. **Review with AI** – use the prompts in `ai-qa/prompts/` to ask the AI to review the code
3. **Generate tests** – ask the AI to generate unit / OPA5 tests using the provided templates
4. **Analyze bugs** – paste a short dump or error log and use the bug analysis prompt
5. **Document findings** – fill in the test case or bug report template

See [`ai-qa/README.md`](ai-qa/README.md) for detailed instructions.

## 📚 Workshop Exercises

| Exercise | Topic | Folder |
|----------|-------|--------|
| 1 | AI Code Review of ABAP Class | `abap/src/` |
| 2 | Generate ABAP Unit Tests with AI | `abap/tests/` |
| 3 | AI-generated UI5 QUnit Tests | `ui5/test/unit/` |
| 4 | AI-generated OPA5 Integration Tests | `ui5/test/integration/` |
| 5 | Bug Root-Cause Analysis with AI | `ai-qa/prompts/` |

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/my-exercise`)
3. Commit your changes (`git commit -m 'Add exercise N'`)
4. Open a Pull Request and request an AI-assisted code review

## 📄 License

This project is licensed under the Apache 2.0 License – see [LICENSE](LICENSE) for details.
