stop();
var tt = getTimer();
this.onEnterFrame = function()
{
   if(getTimer() - tt >= 1000)
   {
      _root.clickSound.attachSound("clickSound");
      _root.clickSound.start();
      _root.startGame();
      delete this.onEnterFrame;
      _root.nextLevel_mc.removeMovieClip();
   }
};
