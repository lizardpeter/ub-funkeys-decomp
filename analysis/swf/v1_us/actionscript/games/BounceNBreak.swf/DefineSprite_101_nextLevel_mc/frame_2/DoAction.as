stop();
var tt = getTimer();
this.onEnterFrame = function()
{
   if(getTimer() - tt >= 3000)
   {
      _root.clickSound.attachSound("clickSound");
      _root.clickSound.start();
      _root.gover();
      _root.lvl_num = 0;
      _root.score = 0;
      delete this.onEnterFrame;
      _root.nextLevel_mc.removeMovieClip();
   }
};
