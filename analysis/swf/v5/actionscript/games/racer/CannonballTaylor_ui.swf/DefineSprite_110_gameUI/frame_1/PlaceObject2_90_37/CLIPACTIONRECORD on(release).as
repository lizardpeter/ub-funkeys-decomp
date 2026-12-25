on(release){
   if(this._currentframe == 1)
   {
      nextFrame();
      _root.container2.game.Pause = true;
   }
   else
   {
      prevFrame();
      _root.container2.game.Pause = false;
   }
}
