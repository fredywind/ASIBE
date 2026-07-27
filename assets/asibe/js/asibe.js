(function($){
  'use strict';

  function closeMobileSidebar(){
    if(window.innerWidth < 992 && document.body.classList.contains('sidebar-open')){
      $('[data-widget="pushmenu"]').PushMenu('collapse');
    }
  }

  window.ASIBE = {
    toast:function(icon,title){
      if(window.Swal){
        Swal.fire({toast:true,position:'top-end',showConfirmButton:false,timer:2800,timerProgressBar:true,icon:icon,title:title});
      }
    },
    confirm:function(options){
      options=options||{};
      if(!window.Swal){return Promise.resolve({isConfirmed:window.confirm(options.text||options.title||'Lanjutkan proses?')});}
      return Swal.fire({title:options.title||'Lanjutkan proses?',text:options.text||'Pastikan data sudah benar.',icon:options.icon||'question',showCancelButton:true,confirmButtonText:options.confirmText||'Ya, lanjutkan',cancelButtonText:'Batal',reverseButtons:true,focusCancel:true});
    },
    postConfirm:function(url,options){
      return ASIBE.confirm(options).then(function(result){
        if(!result.isConfirmed)return;
        Swal.fire({title:'Memproses...',allowOutsideClick:false,didOpen:function(){Swal.showLoading();}});
        return $.ajax({url:url,method:'POST',dataType:'json'}).done(function(res){
          if(res.success){Swal.fire('Berhasil',res.message||'Proses selesai.','success').then(function(){location.reload();});}
          else{Swal.fire('Belum dapat diproses',res.message||'Terjadi kesalahan.','warning');}
        }).fail(function(xhr){
          var m=(xhr.responseJSON&&xhr.responseJSON.message)?xhr.responseJSON.message:'Terjadi kesalahan pada server.';
          Swal.fire('Gagal',m,'error');
        });
      });
    },
    csrfData:function(){
      var name=$('meta[name="csrf-name"]').attr('content'),hash=$('meta[name="csrf-hash"]').attr('content'),o={};
      if(name&&hash)o[name]=hash;
      return o;
    },
    refreshCsrf:function(xhr){
      var name=xhr&&xhr.getResponseHeader?xhr.getResponseHeader('X-CSRF-Name'):null;
      var hash=xhr&&xhr.getResponseHeader?xhr.getResponseHeader('X-CSRF-Hash'):null;
      if(name&&hash){$('meta[name="csrf-name"]').attr('content',name);$('meta[name="csrf-hash"]').attr('content',hash);}
    }
  };

  $(document).ajaxSend(function(e,xhr,settings){
    if(settings.type&&settings.type.toUpperCase()==='POST'){
      settings.data=$.extend({},typeof settings.data==='object'?settings.data:{},ASIBE.csrfData());
    }
  });
  $(document).ajaxComplete(function(e,xhr){ASIBE.refreshCsrf(xhr);});

  $(function(){
    /* Avoid a wide table or chart pushing the AdminLTE content wrapper. */
    $('.card-body table').each(function(){
      if(!$(this).parent().hasClass('table-responsive') && !$(this).closest('.dataTables_wrapper').length){
        $(this).wrap('<div class="table-responsive"></div>');
      }
    });

    /* Close the mobile drawer after navigating and support Escape. */
    $('.main-sidebar a[href]').on('click',function(){closeMobileSidebar();});
    $(document).on('keydown',function(event){
      if(event.key==='Escape'){closeMobileSidebar();}
    });

    /* Keep Chart.js responsive when the sidebar is toggled. */
    $(document).on('collapsed.lte.pushmenu shown.lte.pushmenu',function(){
      window.setTimeout(function(){window.dispatchEvent(new Event('resize'));},180);
    });
  });
})(jQuery);
