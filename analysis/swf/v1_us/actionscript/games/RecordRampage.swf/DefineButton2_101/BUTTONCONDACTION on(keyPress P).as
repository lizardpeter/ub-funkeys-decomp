on(keyPress "P"){
   if(_global.mySkeetShoot.holdEnd)
   {
      _global.mySkeetShoot.mcPause.play();
      _global.mySkeetShoot.PlayGame = false;
      _global.mySkeetShoot.PlayGame2 = false;
   }
}
