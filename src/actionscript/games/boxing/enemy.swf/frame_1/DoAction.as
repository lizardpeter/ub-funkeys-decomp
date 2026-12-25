function trackProgress()
{
   var _loc3_ = this.getBytesLoaded() / this.getBytesTotal() * 100;
   this.stg_mcPreLoader.stg_mcLoadBar._xscale = _loc3_;
   if(_loc3_ == 100)
   {
      _parent._parent.enemyBytesLoaded();
      this.play();
      delete this.onEnterFrame;
   }
}
stop();
System.security.allowDomain("*");
var _isEnemyBeforeKick;
var _nTimeOut;
if(this.getBytesLoaded() == this.getBytesTotal())
{
   _parent._parent.enemyBytesLoaded();
   this.play();
}
else
{
   this.onEnterFrame = trackProgress;
}
