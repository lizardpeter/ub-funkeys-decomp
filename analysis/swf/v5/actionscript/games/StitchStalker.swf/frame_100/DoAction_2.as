function displayGameTime()
{
   var _loc3_ = Math.floor(gameTimer.getCurrentTime());
   var _loc1_ = Math.floor(_loc3_ / 60);
   var _loc2_ = _loc3_ % 60;
   if(_loc1_ < 10)
   {
      strMin = "0" + _loc1_;
   }
   else
   {
      strMin = String(_loc1_);
   }
   if(_loc2_ < 10)
   {
      strSec = "0" + _loc2_;
   }
   else
   {
      strSec = String(_loc2_);
   }
   finalTime = "00:" + strMin + ":" + strSec;
}
stop();
MC_interface.removeMovieClip();
MC_bugCar.removeMovieClip();
YoCar.removeMe();
removeSkidMarks();
displayGameTime();
