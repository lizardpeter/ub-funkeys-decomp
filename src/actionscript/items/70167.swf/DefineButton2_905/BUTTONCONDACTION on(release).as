on(release){
   if(asteroid._currentframe < 20)
   {
      asteroid.gotoAndPlay("explode");
      _parent.playSounds();
   }
}
