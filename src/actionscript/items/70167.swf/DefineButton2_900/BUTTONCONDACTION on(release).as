on(release){
   if(satellite._currentframe < 20)
   {
      satellite.gotoAndPlay("explode");
      _parent.playSounds();
   }
}
