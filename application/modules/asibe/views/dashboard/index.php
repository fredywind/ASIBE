<section class="asibe-hero p-4 p-md-5 mb-4">
  <span class="asibe-eyebrow">KURIKULUM OBE • KETERLACAKAN • CQI</span>
  <h2 class="font-weight-bold">Dari bukti asesmen menuju keputusan mutu</h2>
  <p class="mb-0">ASIBE menjaga keterhubungan Profil Lulusan, CPL, bahan kajian, mata kuliah, CPMK, Sub-CPMK, instrumen, rubrik, bukti, hasil ketercapaian, dan tindakan perbaikan berkelanjutan.</p>
</section>

<div class="asibe-metrics-grid">
<?php
$cards=array(
  array('Profil Lulusan',$master_counts['profiles'],'fa-user-graduate','bg-asibe-blue','PL'),
  array('CPL Aktif',$master_counts['cpl'],'fa-bullseye','bg-asibe-teal','CPL'),
  array('Bahan Kajian',$master_counts['bk'],'fa-layer-group','bg-asibe-gold','BK'),
  array('Mata Kuliah',$master_counts['courses'],'fa-book','bg-asibe-navy','MK')
);
foreach($cards as $c): ?>
  <div class="card metric-card mb-0"><div class="card-body d-flex align-items-center">
    <div class="metric-icon <?= $c[3] ?> mr-3"><i class="fas <?= $c[2] ?>"></i></div>
    <div class="min-w-0"><div class="text-muted small"><?= asibe_e($c[0]) ?></div><div class="h3 font-weight-bold mb-0"><?= (int)$c[1] ?></div></div>
  </div></div>
<?php endforeach; ?>
</div>

<div class="asibe-dashboard-grid">
  <div class="card mb-0">
    <div class="card-header d-flex align-items-center">
      <h3 class="card-title font-weight-bold"><i class="fas fa-chart-column text-primary mr-2"></i>Ketercapaian CPL</h3>
      <div class="ml-auto"><span class="asibe-period-pill"><?= asibe_e($academic_year?$academic_year['name']:'Belum ada periode aktif') ?></span></div>
    </div>
    <div class="card-body">
      <div class="d-flex flex-wrap justify-content-between align-items-center mb-2" style="gap:.5rem">
        <div class="small text-muted">Target skor 70 • target ketercapaian 75%</div>
        <a href="<?= site_url('asibe/measurement') ?>" class="btn btn-sm btn-outline-primary"><i class="fas fa-magnifying-glass-chart mr-1"></i>Lihat Pengukuran</a>
      </div>
      <div class="asibe-cpl-list">
      <?php if(!$cpl_rows): ?>
        <div class="asibe-empty"><i class="fas fa-chart-line fa-2x mb-2 d-block"></i>Belum ada hasil CPL untuk periode aktif.</div>
      <?php endif; ?>
      <?php foreach($cpl_rows as $r):
        $attainment=(float)$r['attainment_percent'];
        $target=(float)$r['target_percent'];
      ?>
        <div class="asibe-cpl-row">
          <span><span class="asibe-code"><?= asibe_e($r['cpl_code']) ?></span></span>
          <span class="asibe-cpl-name"><?= asibe_e($r['short_name']) ?></span>
          <strong class="asibe-cpl-score"><?= asibe_moneyless_number($r['average_score']) ?></strong>
          <div class="asibe-cpl-progress">
            <div class="progress"><div class="progress-bar <?= $attainment<$target?'bg-danger':'bg-success' ?>" style="width:<?= min(100,$attainment) ?>%"></div></div>
            <div class="asibe-progress-caption"><?= asibe_percent($attainment,1) ?> mahasiswa</div>
          </div>
          <div class="asibe-cpl-status"><?= asibe_status_badge($r['status']) ?></div>
        </div>
      <?php endforeach; ?>
      </div>
    </div>
  </div>

  <div class="asibe-stack">
    <div class="card mb-0">
      <div class="card-header"><h3 class="card-title font-weight-bold"><i class="fas fa-link text-success mr-2"></i>Rantai Keterlacakan</h3></div>
      <div class="card-body">
        <div class="trace-chain"><span class="trace-node">PL</span><span class="trace-arrow">→</span><span class="trace-node">CPL</span><span class="trace-arrow">→</span><span class="trace-node">BK</span><span class="trace-arrow">→</span><span class="trace-node">MK</span><span class="trace-arrow">→</span><span class="trace-node">CPMK</span><span class="trace-arrow">→</span><span class="trace-node">Sub</span><span class="trace-arrow">→</span><span class="trace-node">ASM</span><span class="trace-arrow">→</span><span class="trace-node">CQI</span></div>
        <p class="small text-muted mt-3 mb-0">Nilai akhir mata kuliah tidak langsung menjadi nilai CPL. Sumber data adalah item atau dimensi bukti langsung yang sudah ditag, divalidasi, dan dimoderasi.</p>
      </div>
    </div>

    <div class="card mb-0">
      <div class="card-header d-flex align-items-center"><h3 class="card-title font-weight-bold"><i class="fas fa-arrows-rotate text-info mr-2"></i>CQI Prioritas</h3><a href="<?= site_url('asibe/cqi') ?>" class="ml-auto small">Lihat semua</a></div>
      <div class="card-body p-0"><ul class="list-group list-group-flush">
      <?php if(!$cqi_rows): ?><li class="list-group-item text-muted">Belum ada tindakan CQI.</li><?php endif; ?>
      <?php foreach($cqi_rows as $q): ?>
        <li class="list-group-item">
          <div class="d-flex justify-content-between align-items-start" style="gap:.5rem"><b class="asibe-code"><?= asibe_e($q['action_code']) ?></b><span class="badge badge-<?= $q['priority']==='high'||$q['priority']==='critical'?'danger':'warning' ?>"><?= asibe_e(strtoupper($q['priority'])) ?></span></div>
          <div class="small mt-2"><?= asibe_e(mb_strimwidth($q['problem_statement'],0,110,'…')) ?></div>
          <div class="progress mt-2"><div class="progress-bar bg-info" style="width:<?= (float)$q['latest_progress'] ?>%"></div></div>
          <div class="small text-muted mt-1"><?= asibe_percent($q['latest_progress'],0) ?> • Tenggat <?= asibe_e($q['due_date']) ?></div>
        </li>
      <?php endforeach; ?>
      </ul></div>
    </div>
  </div>
</div>
