function stopIt()
{
   CLogger.trace("CarAni::stopIt:");
   clearTimeout(carInt);
   this.gotoAndStop(1);
   this.flag0_mc.stop();
}
function playIt()
{
   CLogger.trace("CarAni::playIt:");
   clearTimeout(carInt);
   carInt = setTimeout(this,"showRacing",(30 + Math.floor(Math.random() * 15)) * 1000);
   this.flag0_mc.play();
}
function showRacing()
{
   CLogger.trace("CarAni::showRacing:");
   clearTimeout(carInt);
   var _loc7_ = true;
   var _loc3_ = 1;
   var _loc4_;
   var _loc2_;
   while(_loc3_ < 5)
   {
      _loc4_ = this["cp" + _loc3_ + "_mc"];
      if(_loc4_ != null)
      {
         _loc2_ = new Object({x:_loc4_._x,y:_loc4_._y});
         this.localToGlobal(_loc2_);
         if(_loc2_.x >= 0 && _loc2_.x <= 800 && _loc2_.y >= 0 && _loc2_.y <= 600)
         {
            _loc7_ = false;
            break;
         }
      }
      _loc3_ = _loc3_ + 1;
   }
   CLogger.trace("CarAni::showRacing: isValid=" + _loc7_);
   if(_loc7_)
   {
      this.race_car3_sfx.playSound();
      this.gotoAndPlay("show");
   }
   carInt = setTimeout(this,"showRacing",(30 + Math.floor(Math.random() * 15)) * 1000);
}
stop();
var race_car3_sfx = this.attachMovie("soundfx_mc","race_car3_sfx",this.getNextHighestDepth());
this.race_car3_sfx.init("race_car3");
this._parent._parent.addSFXSound(this.race_car3_sfx);
