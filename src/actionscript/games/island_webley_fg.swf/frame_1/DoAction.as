function stopIt()
{
   spider.stop();
   var i = 1;
   while(i < 8)
   {
      eval("mcGlow.glow" + i).stop();
      i++;
   }
}
function playIt()
{
   spider.play();
   var i = 1;
   while(i < 8)
   {
      eval("mcGlow.glow" + i).play();
      i++;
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
