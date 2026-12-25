last = getTimer() / 100 - now;
if(last >= time)
{
   if(_root.varNumToShoot > 0)
   {
      if(_root._currentframe == 2)
      {
         _root.newSkeet();
      }
      if(_root._currentframe == 3)
      {
         if(_root.platesFired > 1)
         {
            _root.newSkeet();
         }
         _root.newSkeet();
      }
      if(_root._currentframe == 4)
      {
         trace("lev4 " + _root.platesFired);
         if(_root.platesFired > 1)
         {
            if(random(2) == 0)
            {
               _root.newSkeet();
            }
         }
         _root.newSkeet2();
      }
      if(_root._currentframe == 5)
      {
         trace("lev5 " + _root.platesFired);
         if(_root.platesFired > 1)
         {
            if(random(2) == 0)
            {
               _root.newSkeet();
            }
         }
         _root.newSkeet3();
      }
      if(_root._currentframe == 6)
      {
         trace("lev6 " + _root.platesFired);
         if(_root.platesFired > 1)
         {
            _root.newSkeet();
         }
         _root.newSkeet2();
      }
      if(_root._currentframe == 7)
      {
         if(_root.platesFired > 1)
         {
            _root.newSkeet();
         }
         _root.newSkeet3();
      }
      if(_root._currentframe == 8)
      {
         if(_root.platesFired > 1)
         {
            _root.newSkeet2();
         }
         _root.newSkeet3();
      }
      _root.PlateCnt += 1;
   }
   gotoAndPlay(1);
}
