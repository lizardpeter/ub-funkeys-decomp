onClipEvent(enterFrame){
   if(_global.myMissleGame.rpammo > 1)
   {
      this._alpha = 50;
   }
   else
   {
      this._alpha = 0;
   }
}
