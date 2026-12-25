stop();
this.onEnterFrame = function()
{
   if(_parent.bAllowDecay)
   {
      this.play();
      _parent.bitty_mc._visible = true;
      delete this.onEnterFrame;
   }
};
