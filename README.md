# QA Automation Samples

Small public samples of QA automation checks. Public sample pages only. No client code, pages, names, or data. These are generic parent examples that show scope, acceptance criteria, schedule, and reporting, not a full internal checklist or script.

## Areas covered in samples

- Accessibility: heading order and hierarchy, alt text, translated aria-labels, roles, semantic lists and tables, form labels, keyboard focus, aria-label label in name
- Links: broken links, descriptive text, link behavior, redirects, locale variants
- Layout: responsive breakpoints, zoom reflow, sticky CTA visibility, image resolution and blurry image detection
- Content: metadata, page title, breadcrumb, dynamic pricing area in generic terms
- Performance: page load, large media, autoplay

## Generic automation parent examples

### 1. Weekly global locale link validation

Scope:

- Run on a weekly execution schedule against the global variants of a page set
- Validate all internal and external links for every locale in scope
- Detect 404 responses, and flag other 4xx and 5xx status codes
- Confirm redirects resolve correctly and do not vary unexpectedly per locale
- Capture the failing page, link, status code, and locale in the output report
- Include blurry image detection in the same scheduled run, flagging images that render below their intended resolution

Acceptance criteria:

- All locales in scope are tested through automation
- The script reports failed links with status code and locale
- Redirect behavior is validated per locale
- Blurry or low-resolution images are reported with page and locale
- Output is stored in test run logs and CSV

### 2. Automated accessibility validation

Scope:

- Run against target pages as part of regression and QA coverage
- Pre-check cleanup: dismiss blocking UI such as promo modals, cookie banners, and geo overlays before running checks, so results are not skewed
- General automated accessibility scan against standard rules and violations
- Required accessibility tags and attributes present where a component needs them
- Heading order and hierarchy validation, with no skipped or out-of-sequence levels
- All images verified for alt text, including translated alt text
- Translated aria-labels, correct roles, and semantic markup for lists and tables
- Extended accessibility report generated per run, capturing all findings in detail

Acceptance criteria:

- Automation runs the accessibility scan against the target pages
- Heading order, image alt text, translated aria-labels, roles, and semantic structure are validated
- The extended report is generated and stored as JSON, with output also in test run logs and CSV
- Pass/fail gate: the test asserts zero accessibility errors, and failures block the run

## Execution schedule and reporting

- Weekly scheduled runs for global link, redirect, and blurry image checks, with accessibility scans in the regression cycle
- One consolidated CSV summary per run for quick triage, plus extended JSON detail for accessibility findings
- A dashboard view rolls results up by page, locale, status code, and violation type, so trends and repeat failures are easy to see over time
- Failures are reported with page, locale, step, expected result, and who it affects, ready to file as a defect

## What is here

- features/broken-links.feature
- features/accessibility-basics.feature
- tests/example.spec.ts, Playwright style

## How I work

1. Create a ticket with the request and scope.
2. Run the test.
3. If I find an issue, create a bug ticket, report it, and send it for fix.
4. Retest after the fix.
