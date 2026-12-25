function gamePause(flag)
{
   if(flag == true)
   {
      pauseMe = true;
      pauseF = true;
   }
   else
   {
      pauseMe = false;
      pauseF = false;
   }
}
globalSound = new Sound(this);
globalSound.attachSound();
