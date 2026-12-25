function addDirt(__id, __name, __depth)
{
   if(this.container_mc[__name] == null)
   {
      return this.container_mc.attachMovie(__id, __name, __depth);
   }
}
stop();
this.onEnterFrame = function()
{
   if(this.getBytesTotal() == this.getBytesLoaded())
   {
      this._parent._parent.updateDirtLevel(this._parent._parent.nDirtLevel);
      this.onEnterFrame = null;
   }
};
