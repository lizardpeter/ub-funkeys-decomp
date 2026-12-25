var tt = getTimer();
this.onEnterFrame = function()
{
   if(getTimer() - tt >= 2000)
   {
      _root.ispaused = 0;
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
};
