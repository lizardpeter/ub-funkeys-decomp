this.onEnterFrame = function()
{
   var _loc1_ = _parent;
   if(_loc1_.getBytesLoaded() < _loc1_.getBytesTotal())
   {
      txtLoading = "loading..." + Math.floor(_loc1_.getBytesLoaded() / _loc1_.getBytesTotal() * 100) + "%";
   }
   else
   {
      _loc1_.gotoAndPlay("initialize");
   }
};
