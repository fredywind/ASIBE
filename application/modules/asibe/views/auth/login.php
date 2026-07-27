<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
<title>Masuk | ASIBE</title>
<link rel="stylesheet" href="<?= base_url('assets/asibe/vendor/fontawesome/css/all.min.css') ?>">
<link rel="stylesheet" href="<?= base_url('assets/asibe/vendor/adminlte/css/adminlte.min.css') ?>">
<link rel="stylesheet" href="<?= base_url('assets/asibe/css/asibe.css') ?>">
</head>
<body class="hold-transition login-page">
<div class="asibe-login-shell">
  <section class="asibe-login-story">
    <div class="asibe-login-mark">A</div>
    <div class="eyebrow">KURIKULUM OBE • PENGUKURAN CPL • CQI</div>
    <h1>ASIBE</h1>
    <p>Aplikasi Sistem Informasi OBE untuk mengelola desain kurikulum, RPS, asesmen, ketercapaian CPL, kodefikasi, bukti mutu, serta perbaikan berkelanjutan dalam satu rantai data.</p>
    <div class="asibe-login-chain"><span>PL</span><b>→</b><span>CPL</span><b>→</b><span>BK</span><b>→</b><span>MK</span><b>→</b><span>CPMK</span><b>→</b><span>Sub</span><b>→</b><span>ASM</span><b>→</b><span>CQI</span></div>
  </section>
  <section class="asibe-login-card">
    <div class="asibe-login-card-inner">
      <div class="mb-4"><h2 class="font-weight-bold mb-1">Selamat datang</h2><p class="text-muted mb-0">Masuk menggunakan akun yang telah diberikan.</p></div>
      <?php if($this->session->flashdata('error')): ?><div class="alert alert-danger"><i class="fas fa-circle-exclamation mr-1"></i><?= html_escape($this->session->flashdata('error')) ?></div><?php endif; ?>
      <?= form_open('asibe/login',array('autocomplete'=>'off')) ?>
      <div class="form-group"><label for="username">Username</label><div class="input-group"><input id="username" type="text" name="username" class="form-control" placeholder="Masukkan username" required autofocus><div class="input-group-append"><div class="input-group-text"><span class="fas fa-user"></span></div></div></div></div>
      <div class="form-group"><label for="password">Kata sandi</label><div class="input-group"><input id="password" type="password" name="password" class="form-control" placeholder="Masukkan kata sandi" required><div class="input-group-append"><div class="input-group-text"><span class="fas fa-lock"></span></div></div></div></div>
      <div class="form-group"><label for="captcha">Kode keamanan</label><div class="asibe-captcha-row mb-2"><img id="captcha-image" src="<?= site_url('asibe/captcha') ?>?t=<?= time() ?>" alt="Gambar CAPTCHA" class="border rounded"><button type="button" class="btn btn-light" aria-label="Muat ulang CAPTCHA" onclick="document.getElementById('captcha-image').src='<?= site_url('asibe/captcha') ?>?t='+Date.now()"><i class="fas fa-rotate"></i></button></div><input id="captcha" type="text" name="captcha" class="form-control" placeholder="Masukkan kode pada gambar" required autocomplete="off"></div>
      <button type="submit" class="btn btn-primary btn-block py-2"><i class="fas fa-right-to-bracket mr-1"></i>Masuk ke ASIBE</button>
      <?= form_close() ?>
      <div class="mt-4 footer-note"><i class="fas fa-shield-halved mr-1"></i>Akses dilindungi sesi, CSRF, CAPTCHA Securimage, audit login, dan otorisasi berbasis peran.</div>
    </div>
  </section>
</div>
</body></html>
