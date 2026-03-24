# AI-Assisted QA Resources

This folder contains prompt templates and document templates to accelerate QA activities using Generative AI.

## Folder Structure

```
ai-qa/
├── prompts/
│   ├── abap_review_prompt.md          # Code review prompt for ABAP objects
│   ├── ui5_test_generation_prompt.md  # Test generation prompt for UI5
│   └── bug_analysis_prompt.md         # Root-cause analysis for SAP errors
└── templates/
    ├── test_case_template.md           # Structured test case document
    └── bug_report_template.md          # Structured bug report document
```

## How to Use

1. **Select a prompt** matching your QA activity
2. **Paste the prompt** into your AI tool (GitHub Copilot Chat, ChatGPT, etc.)
3. **Replace the placeholders** (marked with `{...}`) with actual content
4. **Review the AI output** – always apply your domain expertise before accepting suggestions
5. **Fill in the template** using the AI-generated content

## Tips for Better AI Results

- Provide **full context**: paste the entire ABAP class or UI5 controller, not just a snippet
- Include **error messages**: the more detail you give, the better the analysis
- Ask for **step-by-step explanations**: `"Explain your reasoning"` improves accuracy
- **Iterate**: if the first answer is not precise, refine the prompt
- Always **verify** AI-suggested test data against your system's configuration
