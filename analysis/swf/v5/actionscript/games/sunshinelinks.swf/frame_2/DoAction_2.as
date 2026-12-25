function gamePause(flag)
{
   if(flag == true)
   {
      _root.blnPause = true;
   }
   else
   {
      _root.blnPause = false;
      if(blnGame)
      {
         Mouse.hide();
      }
   }
}
_root.blnGame = false;
var globalSound = new Sound(this);
