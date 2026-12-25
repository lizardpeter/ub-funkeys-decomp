function displayGameTime()
{
   var time = Math.floor(gameTimer.getCurrentTime());
   var _min = Math.floor(time / 60);
   var _sec = time % 60;
   if(_min < 10)
   {
      strMin = "0" + _min;
   }
   else
   {
      strMin = String(_min);
   }
   if(_sec < 10)
   {
      strSec = "0" + _sec;
   }
   else
   {
      strSec = String(_sec);
   }
   finalTime = "00:" + strMin + ":" + strSec;
}
stop();
MC_interface.removeMovieClip();
MC_bugCar.removeMovieClip();
YoCar.removeMe();
removeSkidMarks();
displayGameTime();
