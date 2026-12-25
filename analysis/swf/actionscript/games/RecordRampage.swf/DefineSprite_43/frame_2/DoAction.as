last = getTimer() / 100 - now;
if(last >= time)
{
   if(_global.mySkeetShoot.varNumToShoot > 0)
   {
      if(_global.mySkeetShoot._currentframe == 2)
      {
         _global.mySkeetShoot.newSkeet();
      }
      if(_global.mySkeetShoot._currentframe == 3)
      {
         if(_global.mySkeetShoot.platesFired > 1)
         {
            _global.mySkeetShoot.newSkeet();
         }
         _global.mySkeetShoot.newSkeet();
      }
      if(_global.mySkeetShoot._currentframe == 4)
      {
         trace("lev4 " + _global.mySkeetShoot.platesFired);
         if(_global.mySkeetShoot.platesFired > 1)
         {
            if(random(2) == 0)
            {
               _global.mySkeetShoot.newSkeet();
            }
         }
         _global.mySkeetShoot.newSkeet2();
      }
      if(_global.mySkeetShoot._currentframe == 5)
      {
         trace("lev5 " + _global.mySkeetShoot.platesFired);
         if(_global.mySkeetShoot.platesFired > 1)
         {
            if(random(2) == 0)
            {
               _global.mySkeetShoot.newSkeet();
            }
         }
         _global.mySkeetShoot.newSkeet3();
      }
      if(_global.mySkeetShoot._currentframe == 6)
      {
         trace("lev6 " + _global.mySkeetShoot.platesFired);
         if(_global.mySkeetShoot.platesFired > 1)
         {
            _global.mySkeetShoot.newSkeet();
         }
         _global.mySkeetShoot.newSkeet2();
      }
      if(_global.mySkeetShoot._currentframe == 7)
      {
         if(_global.mySkeetShoot.platesFired > 1)
         {
            _global.mySkeetShoot.newSkeet();
         }
         _global.mySkeetShoot.newSkeet3();
      }
      if(_global.mySkeetShoot._currentframe == 8)
      {
         if(_global.mySkeetShoot.platesFired > 1)
         {
            _global.mySkeetShoot.newSkeet2();
         }
         _global.mySkeetShoot.newSkeet3();
      }
      _global.mySkeetShoot.PlateCnt += 1;
   }
   gotoAndPlay(1);
}
