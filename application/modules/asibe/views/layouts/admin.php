<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title><?= asibe_e($page_title) ?> | ASIBE</title>
<meta name="csrf-name" content="<?= $this->security->get_csrf_token_name() ?>">
<meta name="csrf-hash" content="<?= $this->security->get_csrf_hash() ?>">
<link rel="stylesheet" href="<?= base_url('assets/asibe/vendor/fontawesome/css/all.min.css') ?>">
<link rel="stylesheet" href="<?= base_url('assets/asibe/vendor/adminlte/css/adminlte.min.css') ?>">
<link rel="stylesheet" href="<?= base_url('assets/asibe/vendor/datatables/dataTables.bootstrap4.min.css') ?>">
<link rel="stylesheet" href="<?= base_url('assets/asibe/vendor/datatables/responsive.bootstrap4.min.css') ?>">
<link rel="stylesheet" href="<?= base_url('assets/asibe/vendor/sweetalert2/sweetalert2.min.css') ?>">
<link rel="stylesheet" href="<?= base_url('assets/asibe/css/asibe.css') ?>">
</head>
<body class="hold-transition sidebar-mini layout-fixed layout-navbar-fixed text-sm">
<div class="wrapper">
<nav class="main-header navbar navbar-expand navbar-white navbar-light">
<ul class="navbar-nav align-items-center">
<li class="nav-item"><a class="nav-link" data-widget="pushmenu" href="#" role="button" aria-label="Buka atau tutup menu"><i class="fas fa-bars"></i></a></li>
<li class="nav-item asibe-navbar-title ml-1"><strong><?= asibe_e($page_title) ?></strong><small>Kurikulum OBE S1 Teknik Informatika Berbasis AI</small></li>
</ul>
<ul class="navbar-nav ml-auto align-items-center">
<li class="nav-item mr-2"><span class="asibe-period-pill"><i class="far fa-calendar-alt mr-1"></i>Sistem Informasi OBE</span></li>
<li class="nav-item"><a class="nav-link" href="<?= site_url('asibe/logout') ?>" title="Keluar"><i class="fas fa-sign-out-alt mr-1"></i><span class="d-none d-md-inline">Keluar</span></a></li>
</ul>
</nav>
<aside class="main-sidebar sidebar-dark-primary elevation-4">
<a href="<?= site_url('asibe') ?>" class="brand-link"><span class="brand-image img-circle elevation-2 bg-white text-primary text-center" style="width:36px;height:36px;line-height:36px"><b>A</b></span><span class="brand-text font-weight-light"><b>ASIBE</b></span></a>
<div class="sidebar">
<div class="user-panel mt-3 pb-3 mb-3 d-flex"><div class="image"><span class="img-circle elevation-2 d-inline-flex bg-info align-items-center justify-content-center text-white" style="width:36px;height:36px"><i class="fas fa-user"></i></span></div><div class="info"><a href="#" class="d-block"><?= asibe_e($current_user ? $current_user->full_name : 'Pengguna') ?></a><small>Sistem Informasi OBE</small></div></div>
<nav class="mt-2"><ul class="nav nav-pills nav-sidebar flex-column" data-widget="treeview" role="menu" data-accordion="false">
<li class="nav-item"><a href="<?= site_url('asibe') ?>" class="nav-link <?= $this->router->fetch_class()==='dashboard'?'active':'' ?>"><i class="nav-icon fas fa-gauge-high"></i><p>Dashboard</p></a></li>
<li class="nav-header">DESAIN KURIKULUM</li>
<li class="nav-item has-treeview <?= in_array($this->router->fetch_class(),array('master','curriculum'))?'menu-open':'' ?>"><a href="#" class="nav-link"><i class="nav-icon fas fa-sitemap"></i><p>Master & Kurikulum<i class="right fas fa-angle-left"></i></p></a><ul class="nav nav-treeview">
<li class="nav-item"><a href="<?= site_url('asibe/master/profiles') ?>" class="nav-link"><i class="far fa-circle nav-icon"></i><p>Profil Lulusan</p></a></li>
<li class="nav-item"><a href="<?= site_url('asibe/master/cpl') ?>" class="nav-link"><i class="far fa-circle nav-icon"></i><p>CPL Prodi</p></a></li>
<li class="nav-item"><a href="<?= site_url('asibe/master/bk') ?>" class="nav-link"><i class="far fa-circle nav-icon"></i><p>Bahan Kajian</p></a></li>
<li class="nav-item"><a href="<?= site_url('asibe/curriculum') ?>" class="nav-link"><i class="far fa-circle nav-icon"></i><p>Struktur Kurikulum</p></a></li>
<li class="nav-item"><a href="<?= site_url('asibe/traceability') ?>" class="nav-link"><i class="far fa-circle nav-icon"></i><p>Matriks Relasi</p></a></li>
<li class="nav-item"><a href="<?= site_url('asibe/master/codes') ?>" class="nav-link"><i class="far fa-circle nav-icon"></i><p>Registry Kode</p></a></li>
</ul></li>
<li class="nav-item"><a href="<?= site_url('asibe/rps') ?>" class="nav-link <?= $this->router->fetch_class()==='rps'?'active':'' ?>"><i class="nav-icon fas fa-book-open"></i><p>RPS, CPMK & Sub-CPMK</p></a></li>
<li class="nav-header">PELAKSANAAN & PENGUKURAN</li>
<li class="nav-item"><a href="<?= site_url('asibe/assessment') ?>" class="nav-link <?= $this->router->fetch_class()==='assessment'?'active':'' ?>"><i class="nav-icon fas fa-clipboard-check"></i><p>Asesmen & Rubrik</p></a></li>
<li class="nav-item"><a href="<?= site_url('asibe/measurement') ?>" class="nav-link <?= $this->router->fetch_class()==='measurement'?'active':'' ?>"><i class="nav-icon fas fa-chart-line"></i><p>Pengukuran CPL</p></a></li>
<li class="nav-item"><a href="<?= site_url('asibe/cqi') ?>" class="nav-link <?= $this->router->fetch_class()==='cqi'?'active':'' ?>"><i class="nav-icon fas fa-arrows-rotate"></i><p>CQI / PPEPP</p></a></li>
<li class="nav-header">INTEGRASI & BUKTI</li>
<li class="nav-item"><a href="<?= site_url('asibe/sync') ?>" class="nav-link <?= $this->router->fetch_class()==='sync'?'active':'' ?>"><i class="nav-icon fas fa-cloud-arrow-down"></i><p>Sinkronisasi SIAKAD</p></a></li>
<li class="nav-item"><a href="<?= site_url('asibe/reports') ?>" class="nav-link <?= $this->router->fetch_class()==='reports'?'active':'' ?>"><i class="nav-icon fas fa-file-export"></i><p>Laporan & Bukti</p></a></li>
</ul></nav></div></aside>
<div class="content-wrapper">
<section class="content-header"><div class="container-fluid"><div class="row mb-2 align-items-center"><div class="col-sm-8"><h1 class="m-0"><?= asibe_e($page_title) ?></h1></div><div class="col-sm-4"><ol class="breadcrumb float-sm-right"><li class="breadcrumb-item"><a href="<?= site_url('asibe') ?>">ASIBE</a></li><li class="breadcrumb-item active"><?= asibe_e($page_title) ?></li></ol></div></div></div></section>
<section class="content"><div class="container-fluid"><?= $content ?></div></section>
</div>
<footer class="main-footer"><strong>ASIBE <?= asibe_e(isset($asibe['version'])?$asibe['version']:'0.1.1-prototype') ?></strong> — OBE, keterlacakan, pengukuran CPL, dan CQI/PPEPP.<div class="float-right d-none d-sm-inline-block">CI 3.1.13 • PHP 7.4 • MySQL • AdminLTE 3.2</div></footer>
</div>
<script src="<?= base_url('assets/asibe/vendor/jquery/jquery.min.js') ?>"></script>
<script src="<?= base_url('assets/asibe/vendor/bootstrap/js/bootstrap.bundle.min.js') ?>"></script>
<script src="<?= base_url('assets/asibe/vendor/adminlte/js/adminlte.min.js') ?>"></script>
<script src="<?= base_url('assets/asibe/vendor/datatables/jquery.dataTables.min.js') ?>"></script>
<script src="<?= base_url('assets/asibe/vendor/datatables/dataTables.bootstrap4.min.js') ?>"></script>
<script src="<?= base_url('assets/asibe/vendor/datatables/dataTables.responsive.min.js') ?>"></script>
<script src="<?= base_url('assets/asibe/vendor/datatables/responsive.bootstrap4.min.js') ?>"></script>
<script src="<?= base_url('assets/asibe/vendor/sweetalert2/sweetalert2.all.min.js') ?>"></script>
<script src="<?= base_url('assets/asibe/vendor/chartjs/chart.min.js') ?>"></script>
<script src="<?= base_url('assets/asibe/js/asibe.js') ?>"></script>
<script src="<?= base_url('assets/asibe/js/datatables.js') ?>"></script>
<?php if(isset($inline_script)) echo $inline_script; ?>
</body></html>
