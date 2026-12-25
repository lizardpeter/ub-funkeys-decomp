onClipEvent(mouseDown){
   if(_global.mySkeetShoot.PlayGame)
   {
      if(_global.mySkeetShoot.mcPack._currentframe < 3)
      {
         _global.mySkeetShoot.DoubleKill();
         if(_global.mySkeetShoot.sound)
         {
            _global.mySkeetShoot.mySound.start();
         }
         _parent.shoot();
      }
      else if(!_global.mySkeetShoot.sound)
      {
      }
   }
}
