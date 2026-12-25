on(press){
   if(!_parent.pausedPlay)
   {
      if(_global.myMissleGame.gamestate == 1)
      {
         _global.myMissleGame.shipIsFiring = true;
         if(_global.myMissleGame.lammo == 0 and _global.myMissleGame.rdestroyer == 0 or _global.myMissleGame.rammo == 0 and _global.myMissleGame.ldestroyer == 0)
         {
            return undefined;
         }
         if(_global.myMissleGame.whatShip == 2)
         {
            if(_global.myMissleGame.lammo == 0 or _global.myMissleGame.ldestroyer == 0)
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
               _root.rightdestroyer.gotoAndStop(2);
            }
            else
            {
               _global.myMissleGame.playershoot("L");
               _global.myMissleGame.lammo--;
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
                  if(!_global.myMissleGame.ldestroyer == 0)
                  {
                     _root.leftdestroyer.gotoAndStop(2);
                  }
                  else
                  {
                     _root.leftdestroyer.gotoAndStop(3);
                  }
               }
               else
               {
                  _global.myMissleGame.whatShip = 1;
               }
            }
         }
         else if(_global.myMissleGame.rammo == 0 or _global.myMissleGame.rdestroyer == 0)
         {
            _global.myMissleGame.whatShip = 2;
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
         else
         {
            _global.myMissleGame.playershoot("R");
            _global.myMissleGame.rammo--;
            if(_global.myMissleGame.lammo == 0 or _global.myMissleGame.ldestroyer == 0)
            {
               _global.myMissleGame.whatShip = 1;
               if(!_global.myMissleGame.rdestroyer == 0)
               {
                  _root.rightdestroyer.gotoAndStop(2);
               }
               else
               {
                  _root.rightdestroyer.gotoAndStop(3);
               }
               if(_global.myMissleGame.ldestroyer == 0)
               {
                  _root.leftdestroyer.gotoAndStop(3);
               }
               else
               {
                  _root.leftdestroyer.gotoAndStop(1);
               }
            }
            else
            {
               _global.myMissleGame.whatShip = 2;
            }
         }
         _parent.targetCurser.gotoAndPlay(2);
      }
   }
}
