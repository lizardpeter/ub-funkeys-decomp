function init()
{
   var _loc2_ = new data.CDataMng(this);
   this._parent.DataMng = _loc2_;
   this._parent.setDataMng(_loc2_);
}
this.onEnterFrame = function()
{
   if(this.getBytesTotal() == this.getBytesLoaded() && this._parent != null)
   {
      this.init();
      this.onEnterFrame = null;
   }
};
