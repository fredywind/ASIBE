const fs = require('fs');
const path = require('path');
const root = path.resolve(__dirname, '..');
const dest = path.join(root, 'assets', 'asibe', 'vendor');
function copy(src, target){
  fs.mkdirSync(path.dirname(target), {recursive:true});
  fs.cpSync(path.join(root, 'node_modules', src), target, {recursive:true});
}
fs.rmSync(dest,{recursive:true,force:true});
copy('admin-lte/dist', path.join(dest,'adminlte'));
copy('admin-lte/plugins', path.join(dest,'plugins'));
copy('jquery/dist/jquery.min.js', path.join(dest,'jquery/jquery.min.js'));
copy('bootstrap/dist', path.join(dest,'bootstrap'));
copy('@fortawesome/fontawesome-free', path.join(dest,'fontawesome'));
copy('datatables.net/js/jquery.dataTables.min.js', path.join(dest,'datatables/jquery.dataTables.min.js'));
copy('datatables.net-bs4/js/dataTables.bootstrap4.min.js', path.join(dest,'datatables/dataTables.bootstrap4.min.js'));
copy('datatables.net-bs4/css/dataTables.bootstrap4.min.css', path.join(dest,'datatables/dataTables.bootstrap4.min.css'));
copy('datatables.net-responsive/js/dataTables.responsive.min.js', path.join(dest,'datatables/dataTables.responsive.min.js'));
copy('datatables.net-responsive-bs4/js/responsive.bootstrap4.min.js', path.join(dest,'datatables/responsive.bootstrap4.min.js'));
copy('datatables.net-responsive-bs4/css/responsive.bootstrap4.min.css', path.join(dest,'datatables/responsive.bootstrap4.min.css'));
copy('sweetalert2/dist', path.join(dest,'sweetalert2'));
copy('chart.js/dist/chart.min.js', path.join(dest,'chartjs/chart.min.js'));
console.log('ASIBE vendor assets copied to',dest);
