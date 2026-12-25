on(keyPress "<Space>"){
   if(_global.mySkeetShoot.mcPack._currentframe == 3)
   {
      _global.mySkeetShoot.mcPack.gotoAndStop(1);
      if(_global.mySkeetShoot.sound)
      {
         _global.mySkeetShoot.ReloadSound.start();
      }
   }
}
