onClipEvent(keyDown){
   if(Key.getAscii() == 97 || Key.getAscii() == 65)
   {
      if(_global.myMisslegame.lammo == 0 or _global.myMissleGame.ldestroyer == 0)
      {
         _global.myMissleGame.whatShip = 1;
         if(_global.myMissleGame.ldestroyer == 0)
         {
            _root.leftdestroyer.gotoAndStop(3);
         }
         else
         {
            _root.leftdestroyer.gotoAndStop(1);
         }
         if(!_global.myMissleGame.rdestroyer == 0)
         {
            _root.rightdestroyer.gotoAndStop(2);
         }
      }
      else
      {
         _root.playershoot("L");
         _global.myMissleGame.lammo--;
         _global.myMissleGame.whatShip = 2;
         if(!_global.ldestroyer == 0)
         {
            _root.leftdestroyer.gotoAndStop(2);
         }
         if(_global.myMissleGame.rdestroyer == 0)
         {
            _root.rightdestroyer.gotoAndStop(3);
         }
         else
         {
            _root.rightdestroyer.gotoAndStop(1);
         }
      }
   }
   else if(Key.getAscii() == 68 || Key.getAscii() == 100)
   {
      if(_global.myMissleGame.rammo == 0 or _global.myMissleGame.rdestroyer == 0)
      {
         _global.myMissleGame.whatShip = 2;
         if(_global.myMissleGame.rdestroyer == 0)
         {
            _root.rightdestroyer.gotoAndStop(3);
         }
         else
         {
            _root.rightdestroyer.gotoAndStop(1);
         }
         _root.leftdestroyer.gotoAndStop(2);
      }
      else
      {
         _root.playershoot("R");
         _global.myMissleGame.rammo--;
         _global.myMissleGame.whatShip = 1;
         _root.rightdestroyer.gotoAndStop(2);
         if(_global.myMissleGame.ldestroyer == 0)
         {
            _root.leftdestroyer.gotoAndStop(3);
         }
         else
         {
            _root.leftdestroyer.gotoAndStop(1);
         }
      }
   }
}
