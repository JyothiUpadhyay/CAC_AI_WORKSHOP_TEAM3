# ABAP Source Code

This folder contains SAP ABAP objects that serve as the subject of AI-assisted QA exercises.

## Objects

| Object | Type | Description |
|--------|------|-------------|
| `zcl_order_processor.abap` | Class | Processes sales orders – validates, enriches, and saves |
| `zfm_get_customer_data.abap` | Function Module | Retrieves customer master data by customer number |
| `zrep_open_orders.abap` | Report | Lists open sales orders with aging analysis |

## How to Import with abapGit

1. Open abapGit in your SAP system (transaction `ZABAPGIT`)
2. Create a new online repository pointing to this GitHub repo
3. Pull the objects into a development package

## AI Code Review Exercise

Copy the content of any source file and paste it into your preferred AI tool together with the
review prompt from `../../ai-qa/prompts/abap_review_prompt.md`.
