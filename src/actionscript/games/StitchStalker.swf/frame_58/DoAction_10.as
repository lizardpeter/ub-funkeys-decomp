function gamePause(flag)
{
   if(flag == true)
   {
      blnGameOn = false;
      MC_Daffy.MC_Car.stop();
      MC_Daffy.MC_Car.MC_car.stop();
      MC_interface.MC_instructions._visible = false;
      YoCar.stopMe();
   }
   else
   {
      blnGameOn = true;
      MC_interface.MC_instructions._visible = true;
      YoCar.playMe();
      if(blnBadStopped)
      {
      }
      else
      {
         MC_Daffy.MC_Car.play();
         MC_Daffy.MC_Car.MC_car.play();
      }
   }
}
blnGameOn = true;
