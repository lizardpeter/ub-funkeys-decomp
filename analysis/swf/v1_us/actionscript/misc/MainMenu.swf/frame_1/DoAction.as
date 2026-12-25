stop();
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() >= getBytesTotal())
   {
      if(this._parent != undefined)
      {
         this.gotoAndStop("ready");
      }
      delete this.onEnterFrame;
   }
};
