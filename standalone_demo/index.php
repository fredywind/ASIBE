<?php
session_start();
header('Location: '.(isset($_SESSION['asibe_demo_user']) ? 'app.php' : 'login.php'));
exit;
