(function(){
  'use strict';

  function toast(msg,type){
    var n=document.createElement('div');
    n.textContent=msg;
    n.setAttribute('role','status');
    n.style.cssText='position:fixed;right:18px;top:82px;max-width:min(420px,calc(100vw - 36px));background:'+(type==='error'?'#d85151':'#16999b')+';color:#fff;padding:13px 18px;border-radius:10px;box-shadow:0 8px 25px rgba(0,0,0,.18);z-index:9999;font-weight:700;line-height:1.4';
    document.body.appendChild(n);
    setTimeout(function(){if(n.parentNode)n.parentNode.removeChild(n);},2800);
  }

  function confirmAction(message,done){
    if(window.confirm(message)){done();}
  }

  function setSidebar(open){
    document.body.classList.toggle('sidebar-open',open);
    var button=document.getElementById('mobile-menu');
    if(button){button.setAttribute('aria-expanded',open?'true':'false');}
  }

  document.addEventListener('DOMContentLoaded',function(){
    var button=document.getElementById('mobile-menu');
    var backdrop=document.getElementById('sidebar-backdrop');
    if(button){button.addEventListener('click',function(){setSidebar(!document.body.classList.contains('sidebar-open'));});}
    if(backdrop){backdrop.addEventListener('click',function(){setSidebar(false);});}
    document.querySelectorAll('.sidebar a').forEach(function(link){link.addEventListener('click',function(){if(window.innerWidth<=760)setSidebar(false);});});
    document.addEventListener('keydown',function(event){if(event.key==='Escape')setSidebar(false);});
    window.addEventListener('resize',function(){if(window.innerWidth>760)setSidebar(false);});
  });

  window.toast=toast;
  window.confirmAction=confirmAction;
})();
