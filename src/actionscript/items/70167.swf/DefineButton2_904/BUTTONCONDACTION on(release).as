on(release){
   if(rocket._currentframe < 20)
   {
      rocket.gotoAndPlay("explode");
      _parent.playSounds();
   }
}
