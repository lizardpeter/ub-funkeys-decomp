stop();
this.onEnterFrame = function()
{
   if(this.getBytesTotal() == this.getBytesLoaded())
   {
      if(this._parent != null)
      {
         if(this._parent.isBot)
         {
            this.gotoAndStop("bot");
         }
         else if(this._parent.nDirtLevel > 0)
         {
            this.gotoAndStop("hidden");
         }
         else
         {
            this.gotoAndStop("player");
         }
      }
      this.onEnterFrame = null;
   }
};
