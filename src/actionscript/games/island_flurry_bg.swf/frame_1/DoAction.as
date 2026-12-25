function playIt()
{
   mcBearHead.play();
   mcShadow.play();
   for(var i = 1; i <= 3; i++)
   {
      eval("mcFire" + i).play();
      eval("mcFire" + i).mcFlame.play();
   }
   fire_sfx.playSound(10000);
}
function stopIt()
{
   mcBearHead.stop();
   mcShadow.stop();
   for(var i = 1; i <= 3; i++)
   {
      eval("mcFire" + i).stop();
      eval("mcFire" + i).mcFlame.stop();
   }
   fire_sfx.stopSound();
}
this.attachMovie("soundfx_mc", "fire_sfx", this.getNextHighestDepth());
this.fire_sfx.init("gr_flurry");
_parent._parent.addSFXSound(fire_sfx);
stop();
