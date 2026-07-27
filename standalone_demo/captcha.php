<?php
session_start();
$chars='ABCDEFGHJKLMNPQRSTUVWXYZ23456789';$code='';for($i=0;$i<5;$i++){$code.=$chars[random_int(0,strlen($chars)-1)];}
$_SESSION['asibe_demo_captcha']=$code;
header('Content-Type: image/svg+xml');
header('Cache-Control: no-store, no-cache, must-revalidate');
$lines='';for($i=0;$i<7;$i++){$x1=random_int(0,220);$y1=random_int(0,70);$x2=random_int(0,220);$y2=random_int(0,70);$lines.='<line x1="'.$x1.'" y1="'.$y1.'" x2="'.$x2.'" y2="'.$y2.'" stroke="rgba(21,95,160,.25)" stroke-width="1"/>';}
echo '<svg xmlns="http://www.w3.org/2000/svg" width="220" height="70" viewBox="0 0 220 70"><defs><linearGradient id="g"><stop stop-color="#eff7fc"/><stop offset="1" stop-color="#d7f0f0"/></linearGradient></defs><rect width="220" height="70" rx="10" fill="url(#g)"/>'.$lines.'<text x="110" y="46" text-anchor="middle" font-family="monospace" font-size="34" font-weight="700" letter-spacing="7" fill="#0b2f57">'.htmlspecialchars($code,ENT_QUOTES,'UTF-8').'</text></svg>';
