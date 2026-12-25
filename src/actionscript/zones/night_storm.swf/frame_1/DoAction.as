function stopIt()
{
   clearTimeout(aniInt);
   mc_storm.gotoAndStop(2);
}
function playIt()
{
   mc_storm.gotoAndStop(1);
   mc_storm.mc_anim.gotoAndPlay(1);
   clearTimeout(aniInt);
   aniInt = setTimeout(this, "playIt", 30000 + Math.random() * 30 * 1000);
}
stopIt();
