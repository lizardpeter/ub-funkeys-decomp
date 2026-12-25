on(release){
   _root.tempcounter = 0;
   _parent._parent.clicksSound.start();
   _parent.clicksSound.start();
   if(_root.level == 1)
   {
      gotoAndPlay(11);
   }
   else
   {
      play();
   }
}
