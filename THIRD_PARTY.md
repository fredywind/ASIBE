# Third-Party Components

ASIBE is an integration overlay and does not redistribute the full source of the following upstream projects. Install them from their official repositories/package managers and retain their licenses/notices.

| Component | Source | Target | License/notice |
|---|---|---|---|
| JACAT | https://github.com/Akir4d/JACAT | v2.x | See upstream repository |
| CodeIgniter | https://github.com/bcit-ci/CodeIgniter | 3.1.13 | MIT |
| AdminLTE | https://github.com/ColorlibHQ/AdminLTE | 3.2.0 | MIT |
| DataTables server-side CI3 | https://github.com/fauzan1892/datatables-serverside-ci3 | upstream master | MIT |
| SweetAlert2 | https://github.com/sweetalert2/sweetalert2 | 11.x | MIT |
| PhpSpreadsheet | https://github.com/PHPOffice/PhpSpreadsheet | 1.29.x | MIT |
| mPDF | https://github.com/mpdf/mpdf | 8.x | GPL-2.0-only |
| chillerlan/php-qrcode | https://github.com/chillerlan/php-qrcode | 5.0.2 | MIT |
| Securimage | https://github.com/dapphp/securimage | 3.6.8 | BSD-3-Clause |

The local `Asibe_datatable_model.php` implements the DataTables server-side request/response contract with allowlisted tables/columns, pagination, ordering, search, and CSRF integration. The optional `scripts/import_datatables_upstream.sh` can import the exact helper from a locally cloned upstream repository for compatibility review.
