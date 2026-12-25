if(_parent.imPaused)
{
   gotoAndPlay(16);
}
else
{
   _global.myRevengeGame.mc_timer.pauseTime = 0;
   _global.myRevengeGame.mc_timer.gotoAndPlay(2);
}
