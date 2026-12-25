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
var lvl1Text = _parent.getMessage("mg_rr1", ["1"]);
if(lvl1Text == undefined || lvl1Text == "")
{
   lvl1Text = "ROUND 1";
}
var lvl2Text = _parent.getMessage("mg_rr1", ["2"]);
if(lvl2Text == undefined || lvl2Text == "")
{
   lvl2Text = "ROUND 2";
}
var lvl3Text = _parent.getMessage("mg_rr1", ["3"]);
if(lvl3Text == undefined || lvl3Text == "")
{
   lvl3Text = "ROUND 3";
}
