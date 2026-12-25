this.onEnterFrame = function()
{
   if(this.getBytesTotal() == this.getBytesLoaded() && this._width > 0)
   {
      setTimeout(this._parent, "showWindow", 100);
      this.onEnterFrame = null;
   }
};
