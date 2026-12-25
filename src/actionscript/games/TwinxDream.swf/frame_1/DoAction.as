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
txtLevel = _parent.getMessage("level");
if(txtLevel == undefined)
{
   txtlevel = "Level";
}
