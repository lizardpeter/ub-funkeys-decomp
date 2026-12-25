stop();
_parent._btn.enabled = false;
for(var i = 1; i <= 3; i++)
{
   this["mc" + i].gotoAndPlay(2);
}
mc3.mcPeak.play();
mc1.mc.mc.play();
mc2.mc.mc.play();
this._parent.mc_sfx.playSound(1);
