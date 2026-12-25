_parent._btn.enabled = false;
for(var i = 1; i <= 5; i++)
{
   this["mc" + i].play();
   this._parent.mc_sfx.playSound(1);
}
