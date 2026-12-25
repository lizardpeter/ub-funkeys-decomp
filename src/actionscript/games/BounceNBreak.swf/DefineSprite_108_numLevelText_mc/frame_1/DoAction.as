var tt = getTimer();
this.onEnterFrame = function()
{
   if(getTimer() - tt >= 2000)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
};
