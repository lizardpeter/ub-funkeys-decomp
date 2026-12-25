if(_parent.imPaused)
{
   gotoAndPlay(44);
}
else
{
   _global.myFlowerGame.mc_timer.gotoAndPlay(2);
   _global.myFlowerGame.notLoadedYet = false;
   _global.myFlowerGame.lockedAndLoaded = true;
   gotoAndStop(1);
}
