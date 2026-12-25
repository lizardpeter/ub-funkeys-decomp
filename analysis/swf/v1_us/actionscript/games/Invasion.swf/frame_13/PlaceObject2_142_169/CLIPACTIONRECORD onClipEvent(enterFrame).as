onClipEvent(enterFrame){
   if(_global.myMissleGame.rpammo > 0)
   {
      this._alpha = 50;
   }
   else
   {
      this._alpha = 0;
   }
}
