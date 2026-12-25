function playIt()
{
   mcBearHead.play();
   mcShadow.play();
   var i = 1;
   while(i <= 3)
   {
      eval("mcFire" + i).play();
      eval("mcFire" + i).mcFlame.play();
      i++;
   }
   fire_sfx.playSound(10000);
}
function stopIt()
{
   mcBearHead.stop();
   mcShadow.stop();
   var i = 1;
   while(i <= 3)
   {
      eval("mcFire" + i).stop();
      eval("mcFire" + i).mcFlame.stop();
      i++;
   }
   fire_sfx.stopSound();
}
this.attachMovie("soundfx_mc","fire_sfx",this.getNextHighestDepth());
this.fire_sfx.init("gr_flurry");
_parent._parent.addSFXSound(fire_sfx);
stop();
