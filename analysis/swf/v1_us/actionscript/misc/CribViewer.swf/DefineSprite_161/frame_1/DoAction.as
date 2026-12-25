num_loaded = _root.getBytesLoaded();
num_total = _root.getBytesTotal();
num_percent = int(num_loaded / num_total * 100);
setProperty("_root.loading.line", _xscale, num_percent);
_parent.load_txt.text = "LOADING " + num_percent.toString() + "%";
if(num_percent >= 99)
{
   _parent.play();
}
