_parent._btn.enabled = false;
var i = 1;
while(i <= 5)
{
   this["mc" + i].play();
   this._parent.mc_sfx.playSound(1);
   i++;
}
