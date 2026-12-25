nowb = _global.myFlowerGame.getBytesLoaded();
total = _global.myFlowerGame.getBytesTotal();
percent = int(nowb / total * 100);
setProperty("_global.myFlowerGame.loading.line", _xscale, percent);
if(percent >= 99)
{
   _global.myFlowerGame.play();
}
