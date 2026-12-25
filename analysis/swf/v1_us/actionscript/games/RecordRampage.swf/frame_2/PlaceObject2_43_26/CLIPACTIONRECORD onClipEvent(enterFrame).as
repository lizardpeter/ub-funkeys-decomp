onClipEvent(enterFrame){
   _global.mySkeetShoot.BuletsCount();
   if(!_global.mySkeetShoot.holdEnd)
   {
      _global.mySkeetShoot.PlayGame = false;
      _global.mySkeetShoot.Holding();
   }
   _global.mySkeetShoot.Scores();
   if(_global.mySkeetShoot.mcPack._currentframe == 3)
   {
      _global.mySkeetShoot.mcSight.gotoAndStop(2);
   }
   else
   {
      _global.mySkeetShoot.mcSight.gotoAndStop(1);
   }
   if(_global.mySkeetShoot.Plates < 1)
   {
      _global.mySkeetShoot.GameOver = true;
      _global.mySkeetShoot.GoodShot();
      _global.mySkeetShoot.mcGameOver._visible = true;
      if(_global.mySkeetShoot._currentframe == 8)
      {
         _global.mySkeetShoot.mcGameOver.varGameOver = "Game Over";
         _global.mySkeetShoot.mcGameOver.varSuccessText = "Good Job! you hit " + _global.mySkeetShoot.hitPlates + ".";
      }
      else if(_global.mySkeetShoot.hitPlates < _global.mySkeetShoot.varTarget)
      {
         _global.mySkeetShoot.mcGameOver.varGameOver = "Game Over";
         _global.mySkeetShoot.mcGameOver.varSuccessText = "Too bad. You only hit " + _global.mySkeetShoot.hitPlates + ".  You needed " + _global.mySkeetShoot.varTarget + ".";
      }
      else if(_global.mySkeetShoot._currentframe == 7)
      {
         _global.mySkeetShoot.mcGameOver.varGameOver = "Round " + (_global.mySkeetShoot.myLevel + 1);
         _global.mySkeetShoot.mcGameOver.varSuccessText = "This is the last round.  Good luck!";
      }
      else
      {
         _global.mySkeetShoot.mcGameOver.varGameOver = "Round " + (_global.mySkeetShoot.myLevel + 1);
         _global.mySkeetShoot.mcGameOver.varSuccessText = "You need to hit " + _global.mySkeetShoot.nextRoundTarget + " to get to the next level";
      }
      _global.mySkeetShoot.mcGameOver.varScores = "SCORE = " + _global.mySkeetShoot.tScores;
      if(_global.mySkeetShoot.Shans > 90)
      {
         _global.mySkeetShoot.mcGameOver.varBonus = "100 % accuracy = ";
      }
      else
      {
         _global.mySkeetShoot.mcGameOver.varBonus = Math.floor(_global.mySkeetShoot.Shans) + " % accuracy = ";
      }
      _global.mySkeetShoot.mcGameOver.varTotal = "TOTAL = " + _global.mySkeetShoot.tScores;
      _global.mySkeetShoot.Total = _global.mySkeetShoot.tScores;
      _global.mySkeetShoot.PlayGame = false;
   }
   if(_global.mySkeetShoot.PlayGame)
   {
      play();
      _global.mySkeetShoot.timeLeft();
   }
   else
   {
      gotoAndStop(1);
   }
   if(_global.mySkeetShoot.GameOver)
   {
      if(_global.mySkeetShoot.HoldScores > 0)
      {
         _global.mySkeetShoot.HoldScores -= 5;
      }
      else if(_global.mySkeetShoot.HoldScores < 10)
      {
         if(_global.mySkeetShoot.hitPlates < _global.mySkeetShoot.varTarget)
         {
            _global.mySkeetShoot.gotoAndStop("endFrame2");
         }
         else
         {
            _global.mySkeetShoot.nextFrame();
         }
      }
   }
   if(_ymouse < 300)
   {
      _global.longerFlame = true;
   }
   else
   {
      _global.longerFlame = false;
   }
}
