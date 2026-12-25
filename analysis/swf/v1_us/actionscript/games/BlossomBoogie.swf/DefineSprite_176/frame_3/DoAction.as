if(_parent.gameOff != true)
{
   time = Math.floor(num_level_time - (getTimer() - pauseTime - num_start_time) / 1000);
}
if(time == my_time)
{
   play();
}
else
{
   if(time <= 0)
   {
      _global.myFlowerGame.vine.gotoAndStop("allRed");
      gotoAndStop(5);
      _global.myFlowerGame.bln_end_level = true;
      _global.myFlowerGame.end_level();
   }
   if(time == 10)
   {
      _global.myFlowerGame.vine.gotoAndStop("mostRed");
      _global.myFlowerGame.warn_sound.start();
   }
   if(time == 30)
   {
      _global.myFlowerGame.vine.gotoAndStop("alotRed");
   }
   if(time == 45)
   {
      _global.myFlowerGame.vine.gotoAndStop("halfRed");
   }
   if(time == 50)
   {
      _global.myFlowerGame.vine.gotoAndStop("someRed");
   }
   if(time == 100)
   {
      _global.myFlowerGame.vine.gotoAndStop("startRed");
   }
   if(_global.myFlowerGame.num_level == 3)
   {
      if(_global.myFlowerGame.str_movie_rotate != null)
      {
         _global.myFlowerGame.rotate_fruit();
      }
      else
      {
         _global.myFlowerGame.rotate_i = random(8);
         _global.myFlowerGame.rotate_n = random(8);
         _global.myFlowerGame.rotate_fruit();
      }
   }
   minutes = Math.floor(time / 60);
   seconds = Math.floor(time % 60);
   str_time = String(minutes) + " : ";
   if(seconds > 9)
   {
      str_time += String(seconds);
   }
   else
   {
      str_time += "0" + String(seconds);
   }
   play();
}
