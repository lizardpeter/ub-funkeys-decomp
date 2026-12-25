on(release){
   if(!blnPaused)
   {
      trace("Pause pressed");
      _parent.gamePause(true);
      blnPaused = true;
   }
   else
   {
      blnPaused = false;
      trace("unPause pressed");
      _parent.gamePause(false);
   }
}
