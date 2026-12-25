num_loaded = _root.getBytesLoaded();
num_total = _root.getBytesTotal();
num_percent = int(num_loaded / num_total * 100);
setProperty("_root.loading.line", _xscale, num_percent);
if(num_percent >= 99)
{
   _root.gotoAndStop("settings");
}
