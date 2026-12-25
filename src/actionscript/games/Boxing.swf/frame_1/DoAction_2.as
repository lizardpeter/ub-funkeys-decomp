this.createEmptyMovieClip("_smcLoading", 100);
_smcLoading.onEnterFrame = function()
{
   if(this._parent.getBytesLoaded() == this._parent.getBytesTotal())
   {
      this.onEnterFrame = null;
      delete this.onEnterFrame;
      this._parent.gotoAndStop("loaded");
   }
   else
   {
   }
};
