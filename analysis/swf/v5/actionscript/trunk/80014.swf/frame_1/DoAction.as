stop();
this._parent.owner.root.popupMng_mc.openBlock();
this.onEnterFrame = function()
{
   if(this.getBytesTotal() == this.getBytesLoaded())
   {
      if(this._parent.owner != null)
      {
         this.play();
      }
      this.onEnterFrame = null;
   }
};
