stop();
var rndValue = random(4);
if(rndValue == 2)
{
   this.gotoAndPlay(97);
}
else
{
   this.play();
}
this._parent.mc_sfx.playSound(1);
