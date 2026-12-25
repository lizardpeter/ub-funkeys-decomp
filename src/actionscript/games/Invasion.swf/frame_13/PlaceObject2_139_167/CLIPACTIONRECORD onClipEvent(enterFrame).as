onClipEvent(enterFrame){
   if(_global.myMissleGame.lpammo > 1)
   {
      this._alpha = 50;
   }
   else
   {
      this._alpha = 0;
   }
}
