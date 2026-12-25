on(release){
   trace(_root.soundOnBln);
   if(_root.soundOnBln)
   {
      _root.soundOnBln = false;
      _root.globalSound.setVolume(0);
      this.gotoAndStop("soundOffFrame");
   }
   else
   {
      _root.soundOnBln = true;
      _root.globalSound.setVolume(100);
      this.gotoAndStop("soundOnFrame");
   }
}
