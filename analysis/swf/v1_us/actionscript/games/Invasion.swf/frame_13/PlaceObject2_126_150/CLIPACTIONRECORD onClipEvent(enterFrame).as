onClipEvent(enterFrame){
   if(_global.myMissleGame.gamestate == 1)
   {
      _global.myMissleGame.gameloop();
   }
   else if(_global.myMissleGame.gamestate == 2)
   {
      gotoAndPlay(3);
   }
}
