/* cap input rows for the captured run */
options obs=100;
/* write a small config.json so the script's JSON libname has something to read */
filename mkcfg "%sysfunc(pathname(work))/config.json";
data _null_;
  file mkcfg;
  put '{"tenant_id":"11111111-2222-3333-4444-555555555555","client_id":"aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee","redirect_uri":"https://localhost/redirect","resource":"https://graph.microsoft.com"}';
run;
