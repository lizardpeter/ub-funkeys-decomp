on(release){
   if(_parent.ImPaused == true)
   {
      _parent.gamePause(false);
   }
   else
   {
      _parent.gamePause(true);
   }
   _parent._parent.showHelp();
}
