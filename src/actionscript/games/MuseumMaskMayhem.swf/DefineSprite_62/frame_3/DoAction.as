if(_parent.gameOff != true and _global.myRevengeGame.bln_end_level != true)
{
   time = Math.floor(num_level_time - (getTimer() - pauseTime - num_start_time) / 1000);
}
if(_parent.gameOff != true and _global.myRevengeGame.bln_end_level != true)
{
   if(_global.myRevengeGame.bln_game_over == true)
   {
      gotoAndStop(5);
   }
   if(time == my_time)
   {
      play();
   }
   else
   {
      if(time <= 0)
      {
         _global.myRevengeGame.bln_end_level = true;
         _global.myRevengeGame.end_level();
      }
      if(time == _global.myRevengeGame.num_benben_stone)
      {
         _global.myRevengeGame.show_benben();
         _global.myRevengeGame.benben = true;
         benben_time = time;
      }
      if(_global.myRevengeGame.benben == true)
      {
         if(benben_time - time == _global.myRevengeGame.arr_benben_time[_global.myRevengeGame.num_level - 1])
         {
            _global.myRevengeGame.delete_benben();
            _global.myRevengeGame.benben = false;
         }
      }
      if(time == 10)
      {
         _global.myRevengeGame.warn_sound.start();
      }
      if(time % _global.myRevengeGame.level_time_fall == 0 && time != 0 && time < 90)
      {
         _global.myRevengeGame.add_row();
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
}
else if(time <= 0)
{
   trace("time2 =" + time);
   str_time = "";
   _global.myRevengeGame.mc_message._y = 180;
   _global.myRevengeGame.mc_message.gotoAndPlay(2);
   _global.myRevengeGame.remove_all();
   trace("whydiditnotstop1");
   stop();
}
else if(_global.myRevengeGame.bln_end_level)
{
   str_time = "";
   _global.myRevengeGame.mc_message._y = 180;
   _global.myRevengeGame.mc_message.gotoAndPlay(2);
   _global.myRevengeGame.remove_all();
   trace("whydiditnotstop2");
   stop();
}
else if(time == my_time)
{
   play();
}
else
{
   time = unseenTime;
   unseenTime -= 1;
   minutes = Math.floor(time / 60);
   seconds = Math.floor(time % 60);
   str_time = String(minutes) + " : ";
   trace("where is here");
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
