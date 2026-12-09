# Delivery Receipt print fidelity QA

**Run date:** 2026-12-02 (Asia/Manila)  
**Implementation:** `frontend/sales_order_dr.php`  
**QA scope:** isolated workbook copy and synthetic web fixture; no live Sales Order or production data was changed.

## Reference inventory and selection

`Print reference` contains three files:

- `DR Form 2025.xlsm` — authoritative DR source. Its `PrintForm` sheet was opened read-only and exported from a temporary controlled copy.
- `Invoice Template_July-2026 .xlsm` — a separate invoice template (`Input Form`, `PrintForm`, `InvoiceRecord`, `ItemList`, `CustomerList`, `Discount List`, `FolderPath`, `InvoiceList`); not the DR template.
- `04_PA_MARIKINA_FOOD_VENTURES#61427_10192026.pdf` — not a DR output. Its page content contains withdrawal fields such as No., Time, Received, Pick Up Time, and withdrawal item lines. It is supporting evidence for a different form.

The original references were only opened/read. Their starting sizes and timestamps remained unchanged: DR workbook 143,712 bytes (2026-10-27 17:41:54), invoice workbook 508,273 bytes (2026-11-14 16:27:45), PDF 133,885 bytes (2026-10-17 16:47:15). Current SHA-256 values were recorded during QA; no original reference was saved or overwritten.

## Excel output findings

- Active printer: `EPSON LX-310 (Copy 1) on Ne04:`.
- The `PrintForm` sheet exports as one Letter portrait page (`612 × 792 pt`), 100% Zoom, Fit to 1 page wide × 1 page tall, blank PrintArea, gridlines off. Excel reports margins left 9 pt, right 6.12245 pt, top 15 pt, bottom 11.25 pt. Exported PDF/XPS geometry and the printer driver affect effective placement, so copying these nominal margins directly into CSS did not align the rendered values.
- `PrintForm` uses Calibri 9, 10, and 11 pt cell styles. The XPS output contains only values, with no field labels, column labels, rules, borders, logos, or form artwork.
- The printed values are B9 customer name, F9 date, B10 TIN, B11 address, F10 terms (blank in the sample), F11 P.O.H. value, B12 Req No, F12 invoice number (blank in the sample), and A/B/D rows 15–35 for quantity, unit, and description.
- The header merges are B9:D9, B10:C10, and B11:D11. The item area contains 21 rows at approximately 14.02 pt between printed baselines. Long item text overflows into blank cells to the right.
- Input Form G1 holds the DR number, but no `PrintForm` formula references G1 and the controlled direct `PrintForm.ExportAsFixedFormat` output contains no DR number. The input was retained in the web preview controls and is not printed. The workbook's Print button is assigned to `PrintAndClearForm`; its VBA source was not accessible through the read-only automation session and that macro was not executed. Therefore the macro-driven path remains unverified.

## Controlled comparison

Excel and web samples use the same 21 lines and values: `QA CUSTOMER ALPHA`, `QA-TIN-012345`, `123 TEST AVENUE MAKATI CITY`, date `12/02/2026`, request `QA-PO-1202`, P.O.H. `1284429`, 21 quantities/CS units, and the same short, medium, and final long description. The distinctive DR input was `QA-DR-2026-1202` and is absent from the direct Excel print output.

Field coordinates below are glyph bounding-box starts in PDF points. Excel XPS and browser screenshots were rendered at 96 dpi and converted to points (0.75 pt per pixel). The browser screen page box matches the print page content box; its generated PDF was independently checked for Letter dimensions. This is a rendered-layout comparison, not a measurement from a physical print.

| Field | Excel X/Y top (pt) | Web X/Y top (pt) | Origin delta (pt) | Approx. delta (mm) |
|---|---:|---:|---:|---:|
| Customer name | 152.25 / 135.75 | 152.25 / 135.75 | 0 / 0 | 0 |
| DR number | Not printed | Not printed | Not applicable | Not applicable |
| DR date | 299.25 / 135.75 | 300 / 135.75 | +0.75 / 0 | 0.265 |
| TIN | 91.5 / 153.75 | 91.5 / 153.75 | 0 / 0 | 0 |
| Address | 58.5 / 165 | 59.25 / 165 | +0.75 / 0 | 0.265 |
| P.O.H. value | 308.25 / 168.75 | 308.25 / 168.75 | 0 / 0 | 0 |
| Req No | 57.75 / 189.75 | 58.5 / 189.75 | +0.75 / 0 | 0.265 |
| First item quantity | 31.5 / 228 | 30.75 / 228 | −0.75 / 0 | 0.265 |
| First item description | 156.75 / 228 | 156.75 / 228 | 0 / 0 | 0 |
| Last item quantity | 28.5 / 508.5 | 27.75 / 507.75 | −0.75 / −0.75 | 0.375 |
| Last item description | 156.75 / 508.5 | 156.75 / 507.75 | 0 / −0.75 | 0.265 |

Maximum measured origin deviation is 0.75 pt (0.265 mm), within the requested 0.5 mm digital target. Text widths still vary by up to about 3 pt (1.06 mm) from browser font and glyph rendering; physical printer output has not been calibrated. Full measurements are in `Field coordinate comparison.csv`, and the visual overlay is `DR alignment overlay.png`.

Before the final alignment pass, the captured web render was 7.5 pt low at the customer row, 8–12 pt low across later header rows, and about 14 pt low at the first item. TIN also started about 27 pt too far left because the web cell did not span Excel's merged B10:C10 range. The last long description was clipped at the web sheet edge. After the corrections, the measured origins above are within 0.75 pt, the last description reaches the same 385.5 pt right edge, and the 21st item remains aligned without cumulative row drift.

## Implementation

Only `frontend/sales_order_dr.php` was changed:

- Matches measured header and item row positions and item baseline interval.
- Corrects TIN to the Excel B10:C10 span and allows descriptions to overflow the internal grid into blank space.
- Uses the linked `withdrawal_no` for the workbook's Req No slot; keeps the current SO item mapping and uses quantity strings without truncating fractional values.
- Removes the unsupported DR number from the printed layer while retaining the manual DR number input control.
- Preserves the 21-row page capacity and continuation behavior.

No schema, live records, Sales Order preparation, withdrawal processing, invoice calculation, or master data was changed.

## Verification results

| Test | Result | Evidence / limit |
|---|---|---|
| PHP syntax | PASS | `php -l frontend/sales_order_dr.php` and isolated fixture both pass. |
| Excel controlled 21-row sample | PASS | Temporary workbook copy; Excel PDF and XPS retained. |
| Browser PDF rendering and Letter size | PASS | Generated PDFs have `/MediaBox [0 0 612 792]`. |
| 1, 5, 10, 20, 21 items | PASS | Each produces one page. |
| 22 and 42 items | PASS | Each produces two pages. |
| Long product description | PASS | Same test text in Excel/web; no web clip and matching right edge. |
| Long customer name/address | NOT TESTED for Excel equivalence | Web output generated; a matching long-text Excel copy was not exported. |
| Missing optional fields | PASS for browser rendering; NOT TESTED for Excel equivalence | Browser renders one Letter page; no matching blank-field Excel print was captured. |
| DR date placement | PASS | Same date value and measured top coordinate. |
| Manual DR number | BLOCKED for macro workflow | Absent in direct Excel PrintForm and web print; `PrintAndClearForm` VBA path was not read or run. |
| Repeated preview | PASS for geometry | Repeat 21-item PDF has one Letter page and the same file length as the first; PDF hashes differ, so byte identity is not claimed. |
| Sales Order DR action regression | NOT TESTED | Local DB has no usable saved Sales Order; no test transaction was inserted. |
| JavaScript syntax | NOT APPLICABLE | No JavaScript changed. |
| Git working tree/diff review | NOT TESTED | `git` executable is unavailable in this environment. The source edit was limited to the DR template; QA artifacts are under this folder. |
| Physical Epson LX-310 alignment | NOT TESTED | No physical print/calibration was performed. |

## Retained artifacts

- `DR Form 2025 - controlled test.xlsm` — isolated workbook copy populated with QA data.
- `Excel DR controlled test.pdf`, `Excel DR controlled test.xps`, `Excel DR controlled test.png` — direct Excel output and rendering.
- `Web DR controlled test.pdf`, `Web DR controlled test.html`, `Web DR controlled test.png`, `Web DR page crop.png` — corresponding browser output.
- `DR alignment overlay.png` — Excel/web half-opacity overlay.
- `Field coordinate comparison.csv` — measured field origins and deltas.
- `Browser print scenario results.csv` and the numbered scenario HTML/PDF files — pagination checks.
- `sales_order_dr_fixture.php` — isolated fixture generated from the production template to avoid touching business records.

## Remaining limits and status

Digital field origins meet the requested 0.5 mm target in this controlled rendering comparison. Text extents differ slightly because Excel and Chromium use different font/rendering paths. The Excel Print button macro, long-text Excel comparison, live Sales Order route, and physical Epson alignment remain unverified. Do not treat this as a guarantee of mechanical printer alignment or an exact match of the macro-driven Excel workflow.