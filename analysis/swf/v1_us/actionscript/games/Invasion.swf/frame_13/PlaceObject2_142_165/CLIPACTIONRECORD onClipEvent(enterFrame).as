onClipEvent(enterFrame){
   if(_global.myMissleGame.lpammo > 0)
   {
      this._alpha = 50;
   }
   else
   {
      this._alpha = 0;
   }
}
