<?php
// Include this file near the end of application/config/routes.php:
// require APPPATH.'config/routes_asibe.php';
$route['asibe'] = 'asibe/dashboard/index';
$route['asibe/dashboard'] = 'asibe/dashboard/index';
$route['asibe/portal'] = 'asibe/portal/index';
$route['asibe/login'] = 'asibe/auth/login';
$route['asibe/logout'] = 'asibe/auth/logout';
$route['asibe/captcha'] = 'asibe/auth/captcha';
$route['asibe/master/(:any)'] = 'asibe/master/index/$1';
$route['asibe/master/(:any)/data'] = 'asibe/master/data/$1';
$route['asibe/curriculum'] = 'asibe/curriculum/index';
$route['asibe/traceability'] = 'asibe/curriculum/traceability';
$route['asibe/rps'] = 'asibe/rps/index';
$route['asibe/assessment'] = 'asibe/assessment/index';
$route['asibe/measurement'] = 'asibe/measurement/index';
$route['asibe/measurement/recalculate/(:num)'] = 'asibe/measurement/recalculate/$1';
$route['asibe/cqi'] = 'asibe/cqi/index';
$route['asibe/reports'] = 'asibe/reports/index';
$route['asibe/reports/cpl-xlsx'] = 'asibe/reports/cpl_xlsx';
$route['asibe/reports/cpl-pdf'] = 'asibe/reports/cpl_pdf';
$route['asibe/sync'] = 'asibe/sync/index';
$route['asibe/sync/run/(:any)'] = 'asibe/sync/run/$1';
$route['api/asibe/v1/cpl'] = 'asibe/api/cpl';
$route['api/asibe/v1/trace/(:any)'] = 'asibe/api/trace/$1';
