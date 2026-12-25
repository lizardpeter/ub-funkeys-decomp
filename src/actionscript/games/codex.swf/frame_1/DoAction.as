stop();
this.onEnterFrame = function()
{
   this.codex_mc._visible = false;
   if(this.getBytesTotal() == this.getBytesLoaded() && this._width > 0)
   {
      setTimeout(this.codex_mc, "showWindow", 100);
      this.onEnterFrame = null;
   }
};
