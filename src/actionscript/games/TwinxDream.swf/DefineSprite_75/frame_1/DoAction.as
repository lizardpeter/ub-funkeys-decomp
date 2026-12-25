num_loaded = _global.myPrettyPonyGame.getBytesLoaded();
num_total = _global.myPrettyPonyGame.getBytesTotal();
num_percent = int(num_loaded / num_total * 100);
setProperty("_global.myPrettyPonyGame.loading.line", _xscale, num_percent);
if(num_percent >= 99)
{
   _global.myPrettyPonyGame.play();
}
