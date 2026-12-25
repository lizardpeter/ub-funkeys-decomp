MyTimer = function()
{
   var _loc1_ = this;
   _loc1_.myDate = new Date();
   _loc1_.startTime = _loc1_.myDate.getTime();
};
MyTimer.prototype.getCurrentTime = function()
{
   var _loc1_ = this;
   _loc1_.myDate = new Date();
   _loc1_.currentTime = _loc1_.myDate.getTime();
   _loc1_.deltaTime = _loc1_.currentTime - _loc1_.startTime;
   return _loc1_.deltaTime / 1000;
};
