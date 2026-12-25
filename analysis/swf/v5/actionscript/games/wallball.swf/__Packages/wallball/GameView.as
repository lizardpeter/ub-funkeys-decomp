class wallball.GameView extends arkadium.GUIPanel
{
   var _aCandyList;
   var _aCookieList;
   var _aNinjaList;
   var _aPointList;
   var _aSortList;
   var _bGameOver;
   var _nBack;
   var _nBottom;
   var _nCandyCollected;
   var _nCookiesRemaining;
   var _nFront;
   var _nLastNinjaRelease;
   var _nLeft;
   var _nLevel;
   var _nRight;
   var _nScore;
   var _nTop;
   var _sbtHelp;
   var _smcLightBL;
   var _smcLightBR;
   var _smcLightTL;
   var _smcLightTR;
   var _smcLines;
   var _smcMonkey;
   var _smcObjectContainer;
   var _smcPoints;
   var _smcRoundTimer;
   var _stxCandyCollected;
   var _stxCookiesLeft;
   var _stxRoundMessage;
   var _stxScore;
   var _ymouse;
   var attachMovie;
   var bRoundEnded;
   var getNextHighestDepth;
   var nRoundINT;
   var onEnterFrame;
   var onMouseDown;
   var onMouseUp;
   function GameView()
   {
      super.registerPanel(this,"GAME_VIEW");
      Key.addListener(this);
   }
   function onKeyDown()
   {
      if(Key.isDown(40))
      {
         wallball.Main.getInstance().muteSound(true);
      }
      if(Key.isDown(38))
      {
         wallball.Main.getInstance().muteSound(false);
      }
   }
   function onInitialize()
   {
      trace("onInitialize");
      this._aCookieList = new Array();
      this._aNinjaList = new Array();
      this._aCandyList = new Array();
      this._smcMonkey.onInitialize();
      var _loc5_ = Stage.width;
      var _loc6_ = Stage.height;
      this._nLeft = (- _loc5_) / 2;
      this._nRight = _loc5_ / 2;
      this._nTop = (- _loc6_) / 2;
      this._nBottom = _loc6_ / 2;
      this._nFront = 800;
      this._nBack = 0;
      var _loc4_ = [[this._nLeft,this._nTop,this._nBack],[this._nRight,this._nTop,this._nBack],[this._nRight,this._nBottom,this._nBack],[this._nLeft,this._nBottom,this._nBack],[this._nLeft,this._nTop,this._nFront],[this._nRight,this._nTop,this._nFront],[this._nRight,this._nBottom,this._nFront],[this._nLeft,this._nBottom,this._nFront]];
      this._aPointList = new Array(_loc4_.length);
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc4_.length)
      {
         _loc3_ = this._smcPoints.attachMovie("Point_MC","_smcPoint" + _loc2_,this._smcPoints.getNextHighestDepth());
         _loc3_.onInitialize(_loc4_[_loc2_][0],_loc4_[_loc2_][1],_loc4_[_loc2_][2]);
         _loc3_.renderPerspective();
         this._aPointList[_loc2_] = _loc3_;
         _loc2_ = _loc2_ + 1;
      }
      this._smcLines.lineStyle(1);
      this.drawWorldLines();
      arkadium.EventManager.getInstance().addEventListener("START_GAME",mx.utils.Delegate.create(this,this.startGame));
      arkadium.EventManager.getInstance().addEventListener("PAUSE_GAME",mx.utils.Delegate.create(this,this.pauseGame));
      arkadium.EventManager.getInstance().addEventListener("UNPAUSE_GAME",mx.utils.Delegate.create(this,this.unpauseGame));
      arkadium.EventManager.getInstance().addEventListener("TIME_UP",mx.utils.Delegate.create(this,this.timeUp));
      this._sbtHelp.onPress = function()
      {
         wallball.Main.getInstance().parentShowHelp();
      };
      this.startGame();
   }
   function drawWorldLines()
   {
      this._smcLines.moveTo(this._aPointList[0]._x,this._aPointList[0]._y);
      this._smcLines.lineTo(this._aPointList[4]._x,this._aPointList[4]._y);
      this._smcLines.lineTo(this._aPointList[5]._x,this._aPointList[5]._y);
      this._smcLines.lineTo(this._aPointList[1]._x,this._aPointList[1]._y);
      this._smcLines.moveTo(this._aPointList[3]._x,this._aPointList[3]._y);
      this._smcLines.lineTo(this._aPointList[7]._x,this._aPointList[7]._y);
      this._smcLines.lineTo(this._aPointList[6]._x,this._aPointList[6]._y);
      this._smcLines.lineTo(this._aPointList[2]._x,this._aPointList[2]._y);
      this._smcLines.moveTo(this._aPointList[4]._x,this._aPointList[4]._y);
      this._smcLines.lineTo(this._aPointList[7]._x,this._aPointList[7]._y);
      this._smcLines.moveTo(this._aPointList[5]._x,this._aPointList[5]._y);
      this._smcLines.lineTo(this._aPointList[6]._x,this._aPointList[6]._y);
   }
   function startGame()
   {
      super.showMe(true);
      wallball.Main.getInstance().parentGameStart();
      this._nLevel = 0;
      this._nScore = 0;
      this._nCookiesRemaining = 30;
      this.setCookieMeter(this._nCookiesRemaining);
      this._bGameOver = false;
      this.newRound();
   }
   function newRound()
   {
      this._smcRoundTimer.startTime(60,true);
      this.pauseGame();
      this._nLevel++;
      this._stxRoundMessage.text = "Round " + this._nLevel + " : Collect " + this._nLevel * 5 + " Candies!!!";
      this._stxRoundMessage._visible = true;
      this._nCandyCollected = 0;
      this._stxCandyCollected.text = this._nCandyCollected.toString() + "/" + this._nLevel * 5;
      this._stxScore.text = this._nScore.toString();
      this.bRoundEnded = false;
      while(this._aCookieList.length)
      {
         this._aCookieList.pop().removeMovieClip();
      }
      while(this._aNinjaList.length)
      {
         this._aNinjaList.pop().removeMovieClip();
      }
      while(this._aCandyList.length)
      {
         this._aCandyList.pop().removeMovieClip();
      }
      this.nRoundINT = setInterval(this,"beginRound",3000);
   }
   function endRound()
   {
      this.bRoundEnded = true;
      this._smcRoundTimer.stopTime();
      this.onMouseDown = undefined;
      this.onMouseUp = undefined;
      this.dropArm();
   }
   function beginRound()
   {
      clearInterval(this.nRoundINT);
      this._stxRoundMessage._visible = false;
      this._nLastNinjaRelease = getTimer();
      this.unpauseGame();
   }
   function setCookieMeter(nNumCookies)
   {
      this._stxCookiesLeft.text = nNumCookies.toString();
   }
   function candyCollected()
   {
      wallball.Main.getInstance()._cSoundManager.playSoundName("Score");
      this._nScore += 50;
      this._stxScore.text = this._nScore.toString();
      this._nCandyCollected++;
      this._stxCandyCollected.text = this._nCandyCollected.toString() + "/" + this._nLevel * 5;
      if(this._nCandyCollected == this._nLevel * 5)
      {
         this.endRound();
      }
   }
   function updateGame()
   {
      var _loc6_;
      var _loc7_;
      if(!this.bRoundEnded)
      {
         _loc6_ = getTimer();
         _loc7_ = _loc6_ - this._nLastNinjaRelease;
         if(_loc7_ >= 1000)
         {
            this.addNinja();
            this._nLastNinjaRelease = _loc6_;
         }
         if(Key.isDown(32))
         {
            this.throwCookie();
         }
      }
      this._aSortList = new Array();
      this._smcMonkey.updateMovement();
      this._aSortList.push(this._smcMonkey);
      var _loc4_ = this._aCookieList.length - 1;
      var _loc3_;
      var _loc2_;
      var _loc5_;
      while(_loc4_ >= 0)
      {
         this._aCookieList[_loc4_].updateMovement();
         this.checkCookieWorldCollision(this._aCookieList[_loc4_]);
         _loc3_ = this._aNinjaList.length - 1;
         while(_loc3_ >= 0)
         {
            if(this._aCookieList[_loc4_].isColliding(this._aNinjaList[_loc3_]))
            {
               trace("Hit: " + _loc3_);
               _loc2_ = this._aNinjaList.splice(_loc3_,1)[0];
               if(_loc2_._currentframe == 2)
               {
                  trace("add another");
                  this.addCandy(_loc2_._nXPos + 10,_loc2_._nYPos,_loc2_._nZPos);
                  this.addCandy(_loc2_._nXPos - 10,_loc2_._nYPos,_loc2_._nZPos);
               }
               else
               {
                  this.addCandy(_loc2_._nXPos,_loc2_._nYPos,_loc2_._nZPos);
               }
               _loc2_.gotoAndStop(3);
               _loc2_.ninjaHit();
               wallball.Main.getInstance()._cSoundManager.playSoundName("NinjaKill");
               _loc5_ = this._aCookieList[_loc4_].onNinjaHit();
               this._nScore += 100 * _loc5_;
               this._stxScore.text = this._nScore.toString();
               this.addScoreStar(_loc5_,_loc2_._nXPos,_loc2_._nYPos,_loc2_._nZPos);
               break;
            }
            _loc3_ = _loc3_ - 1;
         }
         if(this._smcMonkey.didCookieCollide(this._aCookieList[_loc4_]))
         {
            this.setCookieMeter(++this._nCookiesRemaining);
            this._aCookieList.splice(_loc4_,1)[0].removeMovieClip();
            wallball.Main.getInstance()._cSoundManager.playSoundName("Cookie_Catch");
            this._smcMonkey.playGlow();
         }
         else if(this._aCookieList[_loc4_]._nZPos - this._aCookieList[_loc4_]._nRadius < this._nBack)
         {
            this._aCookieList.splice(_loc4_,1)[0].removeMovieClip();
            if(this._aCookieList.length == 0 && this._nCookiesRemaining == 0)
            {
               trace("GAME OVER: No more cookies");
               this.showGameOver("No more cookies!");
            }
         }
         else
         {
            this._aSortList.push(this._aCookieList[_loc4_]);
         }
         _loc4_ = _loc4_ - 1;
      }
      _loc4_ = this._aNinjaList.length - 1;
      while(_loc4_ >= 0)
      {
         this._aNinjaList[_loc4_].updateMovement();
         if(this._aNinjaList[_loc4_]._nXPos > 1000 || this._aNinjaList[_loc4_]._nXPos < -1000)
         {
            this._aNinjaList.splice(_loc4_,1)[0].removeMovieClip();
         }
         _loc4_ = _loc4_ - 1;
      }
      this._aSortList.push(this._smcObjectContainer._smcNC1);
      this._aSortList.push(this._smcObjectContainer._smcNC2);
      this._aSortList.push(this._smcObjectContainer._smcNC3);
      _loc4_ = this._aCandyList.length - 1;
      while(_loc4_ >= 0)
      {
         this._aCandyList[_loc4_].updateMovement();
         this.checkCookieWorldCollision(this._aCandyList[_loc4_]);
         if(this._smcMonkey.didCookieCollide(this._aCandyList[_loc4_]))
         {
            this.candyCollected();
            this._aCandyList.splice(_loc4_,1)[0].removeMovieClip();
            this._smcMonkey.playSugarRush();
         }
         else if(this._aCandyList[_loc4_]._nZPos <= this._nBack)
         {
            this._aCandyList.splice(_loc4_,1)[0].removeMovieClip();
         }
         else
         {
            this._aSortList.push(this._aCandyList[_loc4_]);
         }
         _loc4_ = _loc4_ - 1;
      }
      this.sortZ();
      if(this.bRoundEnded)
      {
         if(this._aCookieList.length == 0)
         {
            if(this._aCandyList.length == 0)
            {
               this.newRound();
            }
         }
      }
      updateAfterEvent();
   }
   function sortZ()
   {
      this._aSortList.sortOn("_y",Array.NUMERIC);
      var _loc2_ = 0;
      while(_loc2_ < this._aSortList.length)
      {
         this._aSortList[_loc2_].swapDepths(_loc2_ + 1);
         _loc2_ = _loc2_ + 1;
      }
      delete this._aSortList;
   }
   function pauseGame()
   {
      if(this._stxRoundMessage._visible)
      {
         trace("delete: " + this.nRoundINT);
         clearInterval(this.nRoundINT);
      }
      this.onEnterFrame = undefined;
      this.onMouseDown = undefined;
      this.onMouseUp = undefined;
      this.pauseNinjas(true);
      this._smcRoundTimer.pauseTime();
   }
   function unpauseGame()
   {
      if(this._bGameOver)
      {
         this.endGame();
         return undefined;
      }
      if(this._stxRoundMessage._visible)
      {
         this.beginRound();
         trace("start: " + this.nRoundINT);
      }
      this.onEnterFrame = this.updateGame;
      this.onMouseDown = !this.bRoundEnded ? this.throwCookie : undefined;
      this.onMouseUp = !this.bRoundEnded ? this.dropArm : undefined;
      this.pauseNinjas(false);
      this._smcRoundTimer.unpauseTime();
      this.dropArm();
   }
   function pauseNinjas(bPause)
   {
      var _loc2_ = this._aNinjaList.length - 1;
      while(_loc2_ >= 0)
      {
         this._aNinjaList[_loc2_].pauseNinja(bPause);
         _loc2_ = _loc2_ - 1;
      }
   }
   function endGame()
   {
      clearInterval(this.nRoundINT);
      wallball.Main.getInstance().parentGameOver(this._nScore);
      super.showMe(false);
   }
   function throwCookie()
   {
      if(this._ymouse < 100)
      {
         return undefined;
      }
      if(this._nCookiesRemaining > 0)
      {
         this._smcMonkey.raiseArm();
      }
   }
   function throwNow()
   {
      this.addCookie();
      this.setCookieMeter(--this._nCookiesRemaining);
      wallball.Main.getInstance()._cSoundManager.playSoundName("Throw");
   }
   function dropArm()
   {
      this._smcMonkey.dropArm();
   }
   function checkCookieWorldCollision(mcClip)
   {
      if(mcClip._nZPos + mcClip._nRadius > this._nFront)
      {
         mcClip._nZPos = this._nFront - mcClip._nRadius;
         mcClip._nXVel = arkadium.Utility.getRandom(-10,10);
         mcClip._nZVel *= -1;
         wallball.Main.getInstance()._cSoundManager.playSoundName("Hit_Wall_" + arkadium.Utility.getRandom(1,3));
      }
      if(mcClip._nXPos + mcClip._nRadius > this._nRight)
      {
         mcClip._nXPos = this._nRight - mcClip._nRadius;
         mcClip._nXVel *= -1;
         wallball.Main.getInstance()._cSoundManager.playSoundName("Hit_Wall_" + arkadium.Utility.getRandom(1,3));
      }
      else if(mcClip._nXPos - mcClip._nRadius < this._nLeft)
      {
         mcClip._nXPos = this._nLeft + mcClip._nRadius;
         mcClip._nXVel *= -1;
         wallball.Main.getInstance()._cSoundManager.playSoundName("Hit_Wall_" + arkadium.Utility.getRandom(1,3));
      }
   }
   function addScoreStar(nBonusID, nXPos, nYPos, nZPos)
   {
      var _loc2_ = this.getNextHighestDepth();
      var _loc3_ = wallball.ScoreStar(this.attachMovie("ScoreStar_MC","_smcScoreStar" + _loc2_,_loc2_));
      _loc3_.startAnimation(nBonusID,nXPos,nYPos,nZPos);
   }
   function addCookie()
   {
      var _loc2_ = this._smcObjectContainer.getNextHighestDepth();
      var _loc3_ = wallball.CookieClip(this._smcObjectContainer.attachMovie("Cookie_MC","_smcCookie" + _loc2_,_loc2_));
      _loc3_.onInitialize(this._smcMonkey._nXPos,this._smcMonkey._nYPos + 20,this._smcMonkey._nZPos);
      this._aCookieList.push(_loc3_);
   }
   function addNinja()
   {
      var _loc3_ = arkadium.Utility.getRandom(1,3);
      var _loc5_ = Math.random() < 0.5;
      var _loc2_;
      var _loc4_;
      if(_loc3_ == 1)
      {
         if(_loc5_)
         {
            this._smcLightBL.lightOn();
         }
         else
         {
            this._smcLightBR.lightOn();
         }
         _loc2_ = this._smcObjectContainer._smcNC1._smcContainer;
         _loc4_ = 325;
      }
      else if(_loc3_ == 2)
      {
         if(_loc5_)
         {
            this._smcLightTL.lightOn();
         }
         else
         {
            this._smcLightTR.lightOn();
         }
         _loc2_ = this._smcObjectContainer._smcNC2._smcContainer;
         _loc4_ = 515;
      }
      else if(_loc3_ == 3)
      {
         _loc2_ = this._smcObjectContainer._smcNC3._smcContainer;
         _loc4_ = 710;
      }
      var _loc7_ = _loc2_.getNextHighestDepth();
      var _loc8_ = wallball.NinjaClip(_loc2_.attachMovie("Ninja_MC","_smcNinja" + _loc7_,_loc7_));
      var _loc6_ = Math.random() < 0.25;
      wallball.Main.getInstance()._cSoundManager.playSoundName((!_loc6_ ? "Footsteps_" : "Flip_") + arkadium.Utility.getRandom(1,2));
      _loc8_.onInitialize(!_loc5_ ? 1000 : -1000,this._smcMonkey._nYPos,_loc4_,_loc6_);
      this._aNinjaList.push(_loc8_);
   }
   function addCandy(nNinjaX, nNinjaY, nNinjaZ)
   {
      var _loc3_ = this._smcObjectContainer.getNextHighestDepth();
      var _loc2_ = wallball.CandyClip(this._smcObjectContainer.attachMovie("Candy_MC","_smcCandy" + _loc3_,_loc3_));
      _loc2_.onInitialize(nNinjaX,nNinjaY,nNinjaZ);
      this._aCandyList.push(_loc2_);
      trace("ADD CANDY: " + nNinjaX + ", " + nNinjaY + ", " + nNinjaZ);
   }
   function showGameOver(sMessage)
   {
      this.pauseGame();
      this._bGameOver = true;
      this._stxRoundMessage.text = sMessage;
      this._stxRoundMessage._visible = true;
      this.nRoundINT = setInterval(this,"endGame",3000);
   }
   function timeUp()
   {
      this.showGameOver("Time\'s Up!");
   }
}
