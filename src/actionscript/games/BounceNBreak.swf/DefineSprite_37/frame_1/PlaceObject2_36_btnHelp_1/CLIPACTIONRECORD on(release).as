on(release){
   if(_root.ispaused == 0 && _root.gamePaused_bln == 0)
   {
      _root.clickSound.attachSound("clickSound");
      _root.clickSound.start();
      _parent._parent._parent._parent.showHelp();
   }
}
