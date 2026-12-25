stop();
_parent._btn.enabled = false;
var i = 1;
while(i <= 3)
{
   this["mc" + i].gotoAndPlay(2);
   i++;
}
mc3.mcPeak.play();
mc1.mc.mc.play();
mc2.mc.mc.play();
this._parent.mc_sfx.playSound(1);
