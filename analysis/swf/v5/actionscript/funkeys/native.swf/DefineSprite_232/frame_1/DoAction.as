stop();
if(this._parent.funkeyURL != null)
{
   this.onEnterFrame = function()
   {
      var _loc2_;
      if(this.container_mc.getBytesTotal() == this.container_mc.getBytesLoaded() && this.container_mc._width > 0)
      {
         this.container_mc.gotoAndStop(this._parent.mcFightWithFunkey.container_mc._currentframe);
         _loc2_ = {x:this._parent.mcFightWithFunkey.container_mc._x,y:this._parent.mcFightWithFunkey.container_mc._y};
         this._parent.mcFightWithFunkey.localToGlobal(_loc2_);
         this._parent.globalToLocal(_loc2_);
         this._x = _loc2_.x;
         this._y = _loc2_.y;
         this.container_mc._visible = true;
         this._parent.mcFightWithFunkey._visible = false;
         this.gotoAndPlay(2);
         this.onEnterFrame = null;
      }
      else
      {
         this.container_mc._visible = false;
      }
   };
   this.container_mc.loadMovie(this._parent.funkeyURL);
}
