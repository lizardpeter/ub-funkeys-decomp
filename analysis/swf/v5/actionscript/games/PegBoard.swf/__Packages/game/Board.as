class game.Board extends MovieClip
{
   var _cDM;
   var _mcAManager;
   var _mcScPower;
   var _shooter;
   var _smcCurrentBall;
   var _smcNextBall;
   var bInPause;
   var borderMask;
   var nBallCounter;
   var nDepth;
   var nPegDepth = 2000;
   function Board()
   {
      super();
   }
   function onInitialize()
   {
      this._cDM = game.DataManager.getInstance();
      this._cDM.setScore(0);
      this._parent.setScore(0);
      game.MainRadica.getInstance()._cSoundManager.musicSoundStart();
      this.nBallCounter = 20000;
      this._cDM.nCurLevel = 0;
      this.borderMask.swapDepths(905001);
   }
   function pauseGame()
   {
      this.bInPause = true;
      if(this._parent.getNextLevelPanelFrame() > 1)
      {
         if(this._parent.getNextLevelPanelFrame() == 123)
         {
            this._parent._smcNextLevel.cntDown_mc.gotoAndStop(2);
         }
         else
         {
            this._parent._smcNextLevel.stop();
         }
         return undefined;
      }
      this._mcAManager.pauseAll();
      this.disableShooter();
   }
   function unPauseGame()
   {
      this.bInPause = false;
      if(this._parent.getNextLevelPanelFrame() > 1)
      {
         if(this._parent.getNextLevelPanelFrame() == 123)
         {
            this._parent._smcNextLevel.cntDown_mc.gotoAndPlay(2);
         }
         else
         {
            this._parent._smcNextLevel.play();
         }
         return undefined;
      }
      this._mcAManager.unPauseAll();
      this.enableShooter();
   }
   function onReset()
   {
      this.onInitialize();
   }
   function scorePoints(nScore)
   {
      this._cDM.addToScore(nScore);
      this._parent.setScore(this._cDM.getScore());
      this._mcScPower.update();
   }
   function attachPegs()
   {
      var _loc4_;
      var _loc5_;
      var _loc3_;
      this._cDM.nHitBonus = Number(this._cDM._xPegs.attributes.hitedPegsBonusScore);
      this._cDM._oPegTypes = new Object();
      trace("_cDM.nCurLevel " + this._cDM.nCurLevel);
      var _loc2_ = 0;
      var _loc6_;
      while(_loc2_ < this._cDM._xPegs.childNodes.length)
      {
         _loc5_ = Number(this._cDM._xPegs.childNodes[_loc2_].attributes._y);
         if(this._cDM.nCurLevel == 6)
         {
            _loc4_ = Number(this._cDM._xPegs.childNodes[_loc2_].attributes._x - 12) - 25;
         }
         else if(this._cDM.nCurLevel == 7)
         {
            _loc4_ = Number(this._cDM._xPegs.childNodes[_loc2_].attributes._x - 12) - 35;
         }
         else if(this._cDM.nCurLevel == 12)
         {
            _loc4_ = Number(this._cDM._xPegs.childNodes[_loc2_].attributes._x - 12) - 20;
         }
         else if(this._cDM.nCurLevel != 4 && this._cDM.nCurLevel != 14 && this._cDM.nCurLevel != 15)
         {
            _loc4_ = Number(this._cDM._xPegs.childNodes[_loc2_].attributes._x - 12);
         }
         else
         {
            _loc4_ = Number(this._cDM._xPegs.childNodes[_loc2_].attributes._x - 12) - 20;
         }
         _loc3_ = "_mcPeg" + this.nPegDepth++;
         if(this._cDM._xPegs.childNodes[_loc2_].nodeName == "bluePeg")
         {
            this.attachMovie("mcPeg1",_loc3_,this.nPegDepth,{_x:_loc4_,_y:_loc5_,sType:"bluePeg"});
            this[_loc3_].nPoints = Number(this._cDM._xPegs.attributes.blueScore);
            _loc6_ = Number(this._cDM._xPegs.attributes.blueSize);
            this[_loc3_].sAnimation = "anim" + this._cDM._xAnimation.attributes.bluePegAnimation;
         }
         else if(this._cDM._xPegs.childNodes[_loc2_].nodeName == "greenPeg")
         {
            this.attachMovie("mcPeg2",_loc3_,this.nPegDepth,{_x:_loc4_,_y:_loc5_,sType:"greenPeg"});
            this[_loc3_].nPoints = Number(this._cDM._xPegs.attributes.greenScore);
            _loc6_ = Number(this._cDM._xPegs.attributes.greenSize);
            this[_loc3_].sAnimation = "anim" + this._cDM._xAnimation.attributes.greenPegAnimation;
         }
         this[_loc3_].setPegSize(_loc6_);
         this[_loc3_].init();
         this._cDM._aPegs.push(this[_loc3_]);
         _loc2_ = _loc2_ + 1;
      }
      this._cDM.nAllPegs = this._cDM._aPegs.length;
   }
   function imDead(ball)
   {
      var _loc2_ = this._cDM.sLvlEndCount;
      if(this._cDM._oPegTypes[_loc2_] < 1)
      {
         if(this._cDM.nBallsInGame > 0)
         {
            this._shooter.disable();
            return undefined;
         }
         this.nextLevel();
      }
      else if(this._cDM.nBallsLeft < 1)
      {
         if(this._cDM.nBallsInGame > 0)
         {
            this._smcNextBall.getReady();
            return undefined;
         }
         this.clearDataAfterLevel();
         this._shooter.aimOff();
         this.endGame();
      }
      ball.removeMovieClip();
   }
   function attachBall(sBallType, bLastBall)
   {
      var _loc2_;
      this.nDepth = this.nBallCounter + 900010;
      _loc2_ = String("ball" + this.nDepth);
      this.attachMovie("mcBall",_loc2_,this.nDepth,{_x:this._cDM.nBallXPos,_y:this._cDM.nBallYPos});
      this.setBallType(this[_loc2_],sBallType,bLastBall);
      this[_loc2_].setParams();
      if(bLastBall)
      {
         this[_loc2_].bLastBall = bLastBall;
      }
      this.nBallCounter = this.nBallCounter + 1;
      this._smcCurrentBall.gotoAndPlay(sBallType);
   }
   function enableShooter()
   {
      this._shooter.enable();
   }
   function disableShooter()
   {
      this._shooter.disable();
   }
   function shooterCharged()
   {
      this._shooter.charged();
   }
   function addToTube(sType)
   {
      this._smcNextBall.newBall(sType);
   }
   function onLevelStart()
   {
      this._smcNextBall.initOnNewLevel();
      this._shooter.onLevelStart();
      this._mcAManager.onLevelStart();
      game.MainRadica.getInstance()._cEventManager.addEventListener("PAUSE_GAME",mx.utils.Delegate.create(this,this.pauseGame));
      game.MainRadica.getInstance()._cEventManager.addEventListener("UNPAUSE_GAME",mx.utils.Delegate.create(this,this.unPauseGame));
   }
   function nextLevel()
   {
      if(this._cDM.nPMMultiplier > 4)
      {
         this._mcScPower.releaseMeter();
         return undefined;
      }
      this._shooter.aimOff();
      this.clearDataAfterLevel();
      if(this._cDM.nNumLevels > this._cDM.nCurLevel)
      {
         this._parent.showNLScreen();
      }
      else
      {
         this._cDM.bWin = true;
         this.endGame();
      }
   }
   function clearDataAfterLevel()
   {
      if(this._smcNextBall.bCharged)
      {
         this._smcNextBall.bCharged = false;
      }
      this._mcScPower.reset();
      this._mcAManager.onLevelEnd();
      this.removeAllPegs();
      this._shooter.currentBall.removeMovieClip();
   }
   function removeAllPegs()
   {
      var _loc2_ = 0;
      while(_loc2_ < this._cDM._aPegs.length)
      {
         this._cDM._aPegs[_loc2_].removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
      this._cDM._aPegs = new Array();
   }
   function setBallType(ball, type)
   {
      var _loc2_;
      var _loc4_;
      _loc4_ = "_level" + String(this._cDM.nCurLevel);
      _loc2_ = this._cDM._oDataObj[_loc4_];
      switch(type)
      {
         case "steel":
            ball.sType = "steel";
            this._cDM.sBallType = "steel";
            this._cDM.nGravity = Number(_loc2_.xSteelBall.attributes.gravity);
            this._cDM.nBreakSpeed = Number(_loc2_.xSteelBall.attributes.breakSpeed);
            this._cDM.nBounciness = Number(_loc2_.xSteelBall.attributes.bounciness);
            this._cDM.nBounciness *= 0.01;
            this._cDM.nBallRadius = Number(_loc2_.xSteelBall.attributes.ballRadius);
            this._cDM.nDamageRadius = Number(_loc2_.xSteelBall.attributes.damageRadius);
            this._cDM.nBallSpeed = Number(_loc2_.xSteelBall.attributes.speed);
            ball.gotoAndStop("steel");
            break;
         case "blue":
            ball.sType = "blue";
            this._cDM.sBallType = "blue";
            this._cDM.nGravity = Number(_loc2_.xBlueBall.attributes.gravity);
            this._cDM.nBreakSpeed = Number(_loc2_.xBlueBall.attributes.breakSpeed);
            this._cDM.nBounciness = Number(_loc2_.xBlueBall.attributes.bounciness);
            this._cDM.nBounciness *= 0.01;
            this._cDM.nBallRadius = Number(_loc2_.xBlueBall.attributes.ballRadius);
            this._cDM.nBallSpeed = Number(_loc2_.xBlueBall.attributes.speed);
            ball.gotoAndStop("blue");
            break;
         case "red":
            ball.sType = "red";
            this._cDM.sBallType = "red";
            this._cDM.nGravity = Number(_loc2_.xRedBall.attributes.gravity);
            this._cDM.nBreakSpeed = Number(_loc2_.xRedBall.attributes.breakSpeed);
            this._cDM.nBounciness = Number(_loc2_.xRedBall.attributes.bounciness);
            this._cDM.nBounciness *= 0.01;
            this._cDM.nBallRadius = Number(_loc2_.xRedBall.attributes.ballRadius);
            this._cDM.nDamageRadius = Number(_loc2_.xRedBall.attributes.damageRadius);
            this._cDM.nBallSpeed = Number(_loc2_.xRedBall.attributes.speed);
            ball.gotoAndStop("red");
            break;
         case "pink":
            ball.sType = "pink";
            this._cDM.sBallType = "pink";
            this._cDM.nGravity = Number(_loc2_.xPinkBall.attributes.gravity);
            this._cDM.nBreakSpeed = Number(_loc2_.xPinkBall.attributes.breakSpeed);
            this._cDM.nBounciness = Number(_loc2_.xPinkBall.attributes.bounciness);
            this._cDM.nBounciness *= 0.01;
            this._cDM.nDamageRadius = 0;
            this._cDM.nBallRadius = Number(_loc2_.xPinkBall.attributes.ballRadius);
            ball.nMultiplier = Number(_loc2_.xPinkBall.attributes.multiplier);
            this._cDM.nBallSpeed = Number(_loc2_.xPinkBall.attributes.speed);
            ball.gotoAndStop("pink");
            break;
         case "green":
            ball.sType = "green";
            this._cDM.sBallType = "green";
            this._cDM.nGravity = Number(_loc2_.xGreenBall.attributes.gravity);
            this._cDM.nBreakSpeed = Number(_loc2_.xGreenBall.attributes.breakSpeed);
            this._cDM.nBounciness = Number(_loc2_.xGreenBall.attributes.bounciness);
            this._cDM.nBounciness *= 0.01;
            this._cDM.nBallRadius = Number(_loc2_.xGreenBall.attributes.ballRadius);
            this._cDM.nBallSpeed = Number(_loc2_.xGreenBall.attributes.speed);
            this._cDM.nDamageRadius = 0;
            ball.gotoAndStop("green");
            break;
         case "super":
            ball.sType = "super";
            this._cDM.sBallType = "super";
            this._cDM.nGravity = Number(_loc2_.xSuperBall.attributes.gravity);
            this._cDM.nBreakSpeed = Number(_loc2_.xSuperBall.attributes.breakSpeed);
            this._cDM.nBounciness = Number(_loc2_.xSuperBall.attributes.bounciness);
            this._cDM.nBounciness *= 0.01;
            this._cDM.nBallRadius = Number(_loc2_.xSuperBall.attributes.ballRadius);
            ball.nMultiplier = Number(_loc2_.xPinkBall.attributes.multiplier);
            this._cDM.nDamageRadius = Number(_loc2_.xSuperBall.attributes.damageRadius);
            this._cDM.nBallSpeed = Number(_loc2_.xSuperBall.attributes.speed);
            ball.play();
            break;
         case undefined:
            ball.sType = "blue";
            this._cDM.sBallType = "blue";
            this._cDM.nGravity = Number(_loc2_.xBlueBall.attributes.gravity);
            this._cDM.nBreakSpeed = Number(_loc2_.xBlueBall.attributes.breakSpeed);
            this._cDM.nBounciness = Number(_loc2_.xBlueBall.attributes.bounciness);
            this._cDM.nBounciness *= 0.01;
            this._cDM.nBallRadius = Number(_loc2_.xBlueBall.attributes.ballRadius);
            this._cDM.nBallSpeed = Number(_loc2_.xBlueBall.attributes.speed);
            ball.gotoAndStop("blue");
         default:
            return;
      }
   }
   function endGame()
   {
      this._parent.endGame();
   }
}
