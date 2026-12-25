stop();
this.onEnterFrame = function()
{
   this.biobook_mc._visible = false;
   if(this.getBytesTotal() == this.getBytesLoaded() && this._width > 0)
   {
      setTimeout(this.biobook_mc, "showWindow", 100);
      this.onEnterFrame = null;
   }
};
