stop();
_quality = "BEST";
btnCtrl.useHandCursor = false;
Stage.showMenu = false;
var num_loaded;
var num_total;
var num_percent;
this.onEnterFrame = function()
{
   num_loaded = getBytesLoaded();
   num_total = getBytesTotal();
   num_percent = int(num_loaded / num_total * 100);
   if(num_percent >= 99)
   {
      play();
   }
};
