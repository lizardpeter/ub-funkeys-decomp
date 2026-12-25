on(release){
   if(ufo._currentframe < 20)
   {
      ufo.gotoAndPlay("explode");
      _parent.playSounds();
   }
}
