onClipEvent(enterFrame){
   if(_parent == undefined)
   {
      this.gotoAndStop(1);
   }
   trace("play game :" + _root.PlayGame);
   _root.BuletsCount();
   if(!_root.holdEnd)
   {
      _root.PlayGame = false;
      _root.Holding();
   }
   _root.Scores();
   if(_root.mcPack._currentframe == 3)
   {
      _root.mcSight.gotoAndStop(2);
   }
   else
   {
      _root.mcSight.gotoAndStop(1);
   }
   if(_root.Plates < 1)
   {
      _root.GameOver = true;
      _root.GoodShot();
      _root.mcGameOver._visible = true;
      if(_root._currentframe == 8)
      {
         myHitPlatesTxt = String(_root.hitPlates);
         _root.mcGameOver.varGameOver = _parent._parent.getMessage("mg_over");
         if(_root.mcGameOver.varGameOver == undefined)
         {
            _root.mcGameOver.varGameOver = "Game Over";
         }
         trace("_root.hitPlates " + _root.hitPlates);
         _root.mcGameOver.varSuccessText = _parent._parent.getMessage("mg_rr4",[myHitPlatesTxt]);
         if(_root.mcGameOver.varSuccessText == undefined)
         {
            _root.mcGameOver.varSuccessText = "Good Job! you hit " + myHitPlatesTxt + ".";
         }
      }
      else if(_root.hitPlates < _root.varTarget)
      {
         myHitPlatesTxt = String(_root.hitPlates);
         myTargetText = String(_root.varTarget);
         _root.mcGameOver.varGameOver = _parent._parent.getMessage("mg_over");
         _root.mcGameOver.varSuccessText = _parent._parent.getMessage("mg_rr5",[myHitPlatesTxt,myTargetText]);
         if(_root.mcGameOver.varGameOver == undefined)
         {
            _root.mcGameOver.varGameOver = "Game Over";
         }
         if(_root.mcGameOver.varSuccessText == undefined)
         {
            _root.mcGameOver.varSuccessText = "This is the last round.  Good luck!";
         }
      }
      else if(_root._currentframe == 7)
      {
         myLevelText = String(_root.myLevel + 1);
         trace(myLevelText);
         _root.mcGameOver.varGameOver = _parent._parent.getMessage("mg_rr1",[myLevelText]);
         _root.mcGameOver.varSuccessText = _parent._parent.getMessage("mg_rr3");
         if(_root.mcGameOver.varGameOver == undefined)
         {
            _root.mcGameOver.varGameOver = "Round " + myLevelText;
         }
         if(_root.mcGameOver.varSuccessText == undefined)
         {
            _root.mcGameOver.varSuccessText = "Too bad. You only hit " + myHitPlatesTxt + ".  You needed " + myTargetText + ".";
         }
      }
      else
      {
         myLevelText = String(_root.myLevel + 1);
         trace(myLevelText);
         myRoundTarget = String(_root.nextRoundTarget);
         trace(myRoundTarget);
         _root.mcGameOver.varGameOver = _parent._parent.getMessage("mg_rr1",[myLevelText]);
         if(_root.mcGameOver.varGameOver == undefined)
         {
            _root.mcGameOver.varGameOver = "Round " + myLevelText;
         }
         _root.mcGameOver.varSuccessText = _parent._parent.getMessage("mg_rr2",[myRoundTarget]);
         if(_root.mcGameOver.varSuccessText == undefined)
         {
            _root.mcGameOver.varSuccessText = "You need to hit " + myRoundTarget + " to get to the next level";
         }
      }
      _root.mcGameOver.varScores = "SCORE = " + _root.tScores;
      if(_root.Shans > 90)
      {
         _root.mcGameOver.varBonus = "100 % accuracy = ";
      }
      else
      {
         _root.mcGameOver.varBonus = Math.floor(_root.Shans) + " % accuracy = ";
      }
      _root.mcGameOver.varTotal = "TOTAL = " + _root.tScores;
      _root.Total = _root.tScores;
      _root.PlayGame = false;
   }
   if(_root.PlayGame)
   {
      play();
      _root.timeLeft();
   }
   else
   {
      gotoAndStop(1);
   }
   if(_root.GameOver)
   {
      if(_root.HoldScores > 0)
      {
         _root.HoldScores -= 5;
      }
      else if(_root.HoldScores < 10)
      {
         if(_root.hitPlates < _root.varTarget)
         {
            _root.gotoAndStop("endFrame2");
         }
         else if(!_root.ParentPaused)
         {
            trace("play next frame");
            _root.nextFrame();
         }
         else
         {
            holdingOnAMSG = true;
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
}
