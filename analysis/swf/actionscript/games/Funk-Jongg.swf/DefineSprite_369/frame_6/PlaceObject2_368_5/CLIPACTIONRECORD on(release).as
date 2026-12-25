on(release){
   _parent._parent.sndClick.start();
   _parent._parent.myBlnSoundOn = false;
   _parent._parent.g_fSetSoundOn();
   this.gotoAndStop("off");
}
