function stopIt()
{
   spider.stop();
   for(var i = 1; i < 8; i++)
   {
      eval("mcGlow.glow" + i).stop();
   }
}
function playIt()
{
   spider.play();
   for(var i = 1; i < 8; i++)
   {
      eval("mcGlow.glow" + i).play();
   }
}
with(mcGlow)
{
   glow1.gotoAndPlay(150);
   glow2.gotoAndPlay(150);
   glow3.gotoAndPlay(10);
   glow4.gotoAndPlay(25);
   glow5.gotoAndPlay(50);
   glow6.gotoAndPlay(125);
   glow7.gotoAndPlay(50);
}
