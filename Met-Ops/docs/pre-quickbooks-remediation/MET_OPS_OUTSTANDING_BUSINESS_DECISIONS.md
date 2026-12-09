# Outstanding Business Decisions

- Approve the production Sales Order number prefix, separator, padding, and first sequence value. No production number was allocated.
- Decide whether Invoice and Sales Order may coexist for one withdrawal. MET-PREQB-002 remains deferred; no mutual exclusion, linkage, or conversion was added.
- Define how a finalized Sales Order is corrected (for example, an auditable void-and-replace flow). Current regular edits are blocked after finalization.
- Confirm which product U/M values mean ordered quantities must be expressed as Packs when the withdrawal source unit is Box, and what review action is required when `packs_per_box` is absent.
- Confirm outstanding tax, financial, and local invoice print policies identified by the pre-QuickBooks audit.
- Establish verified customer/item mapping, QuickBooks company-file and Web Connector behavior, security/access, backup/restore, and multi-user concurrency prerequisites before enabling QuickBooks posting.
