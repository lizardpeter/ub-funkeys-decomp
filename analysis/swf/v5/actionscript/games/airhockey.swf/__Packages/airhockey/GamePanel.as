class airhockey.GamePanel extends arkadium.GUIPanel
{
   var _bGamePaused;
   var _bLeader;
   var _bPlaySliding;
   var _nDustDepth;
   var _nDustDepthMax;
   var _nGlowInterval;
   var _nPlayer1Score;
   var _nPlayer2Score;
   var _parent;
   var _sbtBoo1;
   var _sbtBoo2;
   var _sbtHelp;
   var _sbtOptions;
   var _smcGoalHitArea1;
   var _smcGoalHitArea2;
   var _smcMallet1;
   var _smcMallet2;
   var _smcPauseAnim;
   var _smcPlayer1Score;
   var _smcPlayer2Score;
   var _smcPuck;
   var _smcPuck2;
   var _smcReady;
   var _smcTableSurface;
   var _smcTimer;
   var dustField_mc;
   var gotoAndPlay;
   var nLastTouched;
   var onEnterFrame;
   var onKeyDown;
   function GamePanel()
   {
      super.registerPanel(this,"GAME_PANEL");
   }
   function onInitialize()
   {
      this._nDustDepth = 10;
      this._nDustDepthMax = 1000;
      this._bPlaySliding = false;
      this._smcGoalHitArea1._visible = false;
      this._smcGoalHitArea2._visible = false;
      this._smcPuck.onInitialize();
      this._smcPuck2.onInitialize();
      this._smcMallet1.onInitialize();
      this._smcMallet2.onInitialize(this._smcPuck,this._smcPuck2);
      this._sbtOptions.onPress = function()
      {
         this._parent.showOptions();
      };
      this._sbtOptions.onRollOver = function()
      {
         airhockey.SoundController.getInstance().playTableButton(true);
      };
      this._sbtHelp.onPress = function()
      {
         this._parent.showHelp();
      };
      this._sbtHelp.onRollOver = function()
      {
         airhockey.SoundController.getInstance().playRollOver();
      };
      this._sbtBoo1.onPress = function()
      {
         airhockey.SoundController.getInstance().playBoo();
      };
      this._sbtBoo2.onPress = function()
      {
         airhockey.SoundController.getInstance().playBoo();
      };
      this._smcTableSurface.onRollOver = function()
      {
         this._parent.showRadicaCursor(false);
      };
      this._smcTableSurface.onRollOut = function()
      {
         this._parent.showRadicaCursor(true);
      };
      airhockey.EventBroadcaster.getInstance().addEventListener("NEW_GAME",mx.utils.Delegate.create(this,this.startGame));
      airhockey.EventBroadcaster.getInstance().addEventListener("PAUSE_GAME",mx.utils.Delegate.create(this,this.pauseGame));
      airhockey.EventBroadcaster.getInstance().addEventListener("UNPAUSE_GAME",mx.utils.Delegate.create(this,this.unpauseGame));
      airhockey.EventBroadcaster.getInstance().addEventListener("NEXT_ROUND",mx.utils.Delegate.create(this,this.newRound));
      airhockey.EventBroadcaster.getInstance().addEventListener("RESUME_GAME",mx.utils.Delegate.create(this,this.newRound));
      airhockey.EventBroadcaster.getInstance().addEventListener("NEW_GAME",mx.utils.Delegate.create(this,this.newGame));
      airhockey.EventBroadcaster.getInstance().addEventListener("TIMES_UP",mx.utils.Delegate.create(this,this.timesUp));
      Key.addListener(this);
      this._smcPauseAnim._visible = false;
   }
   function showRadicaCursor(_bln)
   {
      if(_bln)
      {
         this._parent._parent._parent.root.cursor_mc.setActive(true);
      }
      else
      {
         this._parent._parent._parent.root.cursor_mc.setActive(false);
         Mouse.hide();
      }
   }
   function timesUp()
   {
      this._bGamePaused = true;
      this.pauseGame();
      this._smcPuck.newRound(false);
      this._smcPuck2.newRound(true);
      this._smcPuck._bPuckHeld = false;
      this._smcPuck2._bPuckHeld = false;
      this._smcPuck2._visible = true;
      this._smcMallet1.newRound();
      this._smcMallet2.newRound();
      airhockey.GlobalDataManager.getInstance()._nSecondsRemaining = 0;
      airhockey.GlobalDataManager.getInstance()._sTimeRemaining = this._smcTimer.getTimeString();
      airhockey.GlobalDataManager.getInstance()._bTimeLeft = this._smcTimer.isTimeLeft();
      this._parent.showPanel("ROUND_PANEL");
      this._smcTimer.gotoSuddenDeath();
   }
   function newGame()
   {
   }
   function showOptions()
   {
      airhockey.SoundController.getInstance().playTableButton();
      this._bGamePaused = true;
      this.pauseGame();
      this._parent.showPanel("OPTIONS_PANEL");
   }
   function showHelp()
   {
      airhockey.SoundController.getInstance().playTableButton();
      this._bGamePaused = true;
      this.pauseGame();
      this._parent._parent._parent.showHelp();
   }
   function detectKeyPresses()
   {
      if(this._bGamePaused)
      {
         return undefined;
      }
      if(Key.getCode() == 80)
      {
         if(this.onEnterFrame)
         {
            this.pauseGame();
         }
         else
         {
            this.unpauseGame();
         }
      }
   }
   function startGame()
   {
      super.showMe(true);
      this._parent._parent._parent.gameStart(true);
      this._bLeader = null;
      airhockey.GlobalDataManager.getInstance()._bHatKiller = false;
      airhockey.GlobalDataManager.getInstance()._bShutoutSave = false;
      airhockey.GlobalDataManager.getInstance()._nLeadPoints = 0;
      this._smcPuck.resetValues();
      this._smcPuck2.resetValues();
      this._smcPuck2._visible = false;
      this._smcMallet1.resetValues(airhockey.GlobalDataManager.getInstance()._nCurrentMallet);
      this._smcMallet2.resetValues(airhockey.GlobalDataManager.getInstance()._nCurrentMallet);
      this._smcPlayer1Score.gotoAndStop(2);
      this._smcPlayer2Score.gotoAndStop(1);
      this._nPlayer1Score = 0;
      this._nPlayer2Score = 0;
      this.setPlayerScore(true,this._nPlayer1Score);
      this.setPlayerScore(false,this._nPlayer2Score);
      this._smcTimer.startTime(120,true);
      this._smcTableSurface.gotoAndStop(airhockey.GlobalDataManager.getInstance()._nCurrentTable * 20 + 1);
      airhockey.GlobalDataManager.getInstance()._bSuddenDeath = false;
      this.onKeyDown = this.detectKeyPresses;
      this._smcMallet1.newRound();
      trace(airhockey.GlobalDataManager.getInstance()._nCurrentRound);
      if(airhockey.GlobalDataManager.getInstance()._bHelpOn && airhockey.GlobalDataManager.getInstance()._nCurrentRound == 2)
      {
         this.showHelp();
      }
      else
      {
         this.newRound();
      }
   }
   function showPanel(pParam)
   {
      this.gotoAndPlay(1);
   }
   function addDust(movieToAdd)
   {
      var _loc3_ = movieToAdd.vx * movieToAdd.vx + movieToAdd.vy * movieToAdd.vy;
      var _loc4_;
      if(_loc3_ > 0.5)
      {
         movieToAdd._nDustDepth++;
         if(movieToAdd._nDustDepth >= movieToAdd._nDustDepthMax)
         {
            movieToAdd._nDustDepth -= 190;
         }
         _loc4_ = movieToAdd._nDustDepth % 2 != 0 ? false : true;
         if(_loc4_)
         {
            this.dustField_mc.attachMovie("dust","dust" + movieToAdd._nDustDepth,movieToAdd._nDustDepth,{_x:movieToAdd._x,_y:movieToAdd._y});
         }
      }
   }
   function roundCompleted(bPlayerScored)
   {
      this._bGamePaused = true;
      this.pauseGame();
      this._smcPuck.newRound(bPlayerScored);
      this._smcMallet1.newRound();
      this._smcMallet2.newRound();
      airhockey.GlobalDataManager.getInstance()._nSecondsRemaining = this._smcTimer.getSecondsLeft();
      airhockey.GlobalDataManager.getInstance()._sTimeRemaining = this._smcTimer.getTimeString();
      airhockey.GlobalDataManager.getInstance()._bTimeLeft = this._smcTimer.isTimeLeft();
      airhockey.GlobalDataManager.getInstance()._bEarly = this._smcTimer.isEarly();
      airhockey.GlobalDataManager.getInstance()._bLate = this._smcTimer.isLate();
      airhockey.GlobalDataManager.getInstance()._bPlayerScored = bPlayerScored;
      this._parent.showPanel("ROUND_PANEL");
   }
   function newRound()
   {
      this.pauseGame();
      airhockey.SoundController.getInstance().turnAmbientOn(true);
      airhockey.SoundController.getInstance().turnSoundOn(true);
      this._smcReady.gotoAndPlay(1);
      airhockey.SoundController.getInstance().playReadyGO();
      this._smcReady._visible = true;
      this.onEnterFrame = this.monitorAnimation;
   }
   function monitorAnimation()
   {
      if(this._smcReady._currentframe == this._smcReady._totalframes)
      {
         this.startRound();
      }
   }
   function startRound()
   {
      this.onEnterFrame = undefined;
      this._smcReady._visible = false;
      this._smcReady.stop();
      this._smcMallet1.showGlow(false);
      clearInterval(this._nGlowInterval);
      this.unpauseGame();
   }
   function pauseGame()
   {
      this._smcReady.gotoAndStop(1);
      this._smcReady._visible = false;
      airhockey.SoundController.getInstance().stopSoundName("ready_GO.wav");
      this._parent._smcRoundPanel.hideThisPanel();
      clearInterval(this._parent._smcRoundPanel._nContinueINT);
      this._smcMallet1.pauseGame(true);
      this._smcTimer.pauseTime();
      airhockey.SoundController.getInstance().stopSliding();
      delete this.onEnterFrame;
   }
   function unpauseGame()
   {
      this._smcMallet1.pauseGame(false);
      this._smcTimer.unpauseTime();
      airhockey.SoundController.getInstance().playSliding();
      this._bGamePaused = false;
      this.onEnterFrame = this.updateMovement;
   }
   function endGame()
   {
      this.onKeyDown = undefined;
      airhockey.EventBroadcaster.getInstance().broadcastMessage("SHOW_INTRO");
      super.showMe(false);
   }
   function setPlayerScore(bPlayer1, nPoint)
   {
      if(bPlayer1)
      {
         this._nPlayer1Score = nPoint;
         this._smcPlayer1Score._smcDigit.gotoAndStop(this._nPlayer1Score + 1);
         airhockey.GlobalDataManager.getInstance()._nP1Score = this._nPlayer1Score;
      }
      else
      {
         this._nPlayer2Score = nPoint;
         this._smcPlayer2Score._smcDigit.gotoAndStop(this._nPlayer1Score + 1);
         airhockey.GlobalDataManager.getInstance()._nP2Score = this._nPlayer2Score;
      }
   }
   function scorePoint(bPlayer1)
   {
      airhockey.GlobalDataManager.getInstance()._bSelfScored = this.nLastTouched == 1 && bPlayer1 == false;
      var _loc3_ = false;
      if(this._bLeader != null)
      {
         if(this._bLeader)
         {
            if(bPlayer1)
            {
               trace("player in lead");
            }
            else
            {
               trace("player lost lead, computer is new lead");
               _loc3_ = true;
            }
         }
         else if(!bPlayer1)
         {
            trace("computer in lead");
         }
         else
         {
            trace("computer lost lead, player is new lead");
            _loc3_ = true;
         }
      }
      if(_loc3_)
      {
         airhockey.GlobalDataManager.getInstance()._bHatKiller = airhockey.GlobalDataManager.getInstance()._nLeadPoints == 2;
         airhockey.GlobalDataManager.getInstance()._bShutoutSave = airhockey.GlobalDataManager.getInstance()._nLeadPoints == 5 || airhockey.GlobalDataManager.getInstance()._nLeadPoints == 6;
         airhockey.GlobalDataManager.getInstance()._nLeadPoints = 0;
      }
      airhockey.GlobalDataManager.getInstance()._nLeadPoints++;
      this._bLeader = bPlayer1;
      trace("LEADER: " + (!this._bLeader ? "Computer" : "Player") + ", POINTS: " + airhockey.GlobalDataManager.getInstance()._nLeadPoints);
      if(bPlayer1)
      {
         this._nPlayer1Score++;
         this._smcPlayer1Score._smcDigit.gotoAndStop(this._nPlayer1Score + 1);
         airhockey.GlobalDataManager.getInstance()._nP1Score = this._nPlayer1Score;
      }
      else
      {
         this._nPlayer2Score++;
         this._smcPlayer2Score._smcDigit.gotoAndStop(this._nPlayer2Score + 1);
         airhockey.GlobalDataManager.getInstance()._nP2Score = this._nPlayer2Score;
      }
      this.roundCompleted(bPlayer1);
   }
   function showQuit()
   {
      this.pauseGame();
      airhockey.EventBroadcaster.getInstance().broadcastMessage("SHOW_QUIT");
   }
   function showGameOver(bPlayer1)
   {
      this.pauseGame();
      airhockey.EventBroadcaster.getInstance().broadcastMessage("SHOW_GAMEOVER",bPlayer1);
   }
   function scoreGoal(mcPuck)
   {
      this.scorePoint(mcPuck._x >= Stage.width / 2 ? true : false);
   }
   function malletLifted(oMallet)
   {
      if(this._smcMallet2.nState == 3)
      {
         return undefined;
      }
      if(this._smcPuck._bPuckHeld)
      {
         this._smcPuck._bPuckHeld = false;
         this._smcPuck.vx = oMallet.vx;
         this._smcPuck.vy = oMallet.vy;
         airhockey.SoundController.getInstance().playSliding();
      }
      if(this._smcPuck2._visible && this._smcPuck2._bPuckHeld)
      {
         this._smcPuck2._bPuckHeld = false;
         this._smcPuck2.vx = oMallet.vx;
         this._smcPuck2.vy = oMallet.vy;
         airhockey.SoundController.getInstance().playSliding();
      }
   }
   function malletDropped(oMallet)
   {
      if(this.onEnterFrame)
      {
         airhockey.SoundController.getInstance().playMalletDrop();
      }
      var _loc3_ = this._smcPuck._x - oMallet._x;
      var _loc2_ = this._smcPuck._y - oMallet._y;
      var _loc5_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
      if(_loc5_ < oMallet._nRadius + this._smcPuck._nRadius)
      {
         trace("hold");
         this._smcPuck.holdPuck(oMallet,_loc3_,_loc2_);
         airhockey.SoundController.getInstance().stopSliding();
      }
      if(this._smcPuck2._visible)
      {
         _loc3_ = this._smcPuck2._x - oMallet._x;
         _loc2_ = this._smcPuck2._y - oMallet._y;
         _loc5_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
         if(_loc5_ < oMallet._nRadius + this._smcPuck2._nRadius)
         {
            trace("hold");
            this._smcPuck2.holdPuck(oMallet,_loc3_,_loc2_);
            airhockey.SoundController.getInstance().stopSliding();
         }
      }
   }
   function updatePuck(mcPuck)
   {
      if(this._smcGoalHitArea1.hitTest(mcPuck._x,mcPuck._y) || this._smcGoalHitArea2.hitTest(mcPuck._x,mcPuck._y))
      {
         if(mcPuck.updateMovement(true))
         {
            this.scoreGoal(mcPuck);
         }
      }
      else
      {
         mcPuck.updateMovement(false);
      }
   }
   function updateMovement()
   {
      this._smcMallet1.updateMovement();
      if(this._smcPuck2._visible)
      {
         this._smcMallet2.updateMovementOT();
      }
      else
      {
         this._smcMallet2.updateMovement();
      }
      this.updatePuck(this._smcPuck);
      if(this._smcPuck2._visible)
      {
         this.updatePuck(this._smcPuck2);
         this.checkPuckCollision(this._smcPuck,this._smcPuck2);
      }
      if(!this._smcMallet1.isMalletRaised())
      {
         if(!this._smcPuck._bPuckHeld)
         {
            this.checkCollision(this._smcMallet1,this._smcPuck,1);
         }
         if(this._smcPuck2._visible && !this._smcPuck2._bPuckHeld)
         {
            this.checkCollision(this._smcMallet1,this._smcPuck2,1);
         }
      }
      if(!this._smcMallet2.isMalletRaised())
      {
         if(!this._smcPuck._bPuckHeld)
         {
            this.checkCollision(this._smcMallet2,this._smcPuck,2);
         }
         if(this._smcPuck2._visible && !this._smcPuck2._bPuckHeld)
         {
            this.checkCollision(this._smcMallet2,this._smcPuck2,2);
         }
      }
      updateAfterEvent();
   }
   function checkCollision(ball0, ball1, nPlayerID)
   {
      var _loc5_ = ball1._x - ball0._x;
      var _loc4_ = ball1._y - ball0._y;
      var _loc6_ = Math.sqrt(_loc5_ * _loc5_ + _loc4_ * _loc4_);
      var _loc11_;
      var _loc12_;
      var _loc13_;
      var _loc14_;
      var _loc21_;
      var _loc8_;
      var _loc10_;
      var _loc19_;
      var _loc15_;
      var _loc9_;
      var _loc7_;
      var _loc16_;
      var _loc23_;
      var _loc17_;
      var _loc18_;
      var _loc20_;
      var _loc22_;
      if(_loc6_ < ball0._nRadius + ball1._nRadius)
      {
         _loc11_ = ball0.vx / 2;
         _loc12_ = ball0.vy / 2;
         _loc13_ = ball1.vx / 2;
         _loc14_ = ball1.vy / 2;
         do
         {
            ball0._x -= _loc11_;
            ball0._y -= _loc12_;
            ball1._x -= _loc13_;
            ball1._y -= _loc14_;
            _loc5_ = ball1._x - ball0._x;
            _loc4_ = ball1._y - ball0._y;
            _loc6_ = Math.sqrt(_loc5_ * _loc5_ + _loc4_ * _loc4_);
         }
         while(_loc6_ < ball0._nRadius + ball1._nRadius);
         airhockey.SoundController.getInstance().playMalletHitPuck();
         this.nLastTouched = nPlayerID;
         _loc21_ = Math.atan2(_loc4_,_loc5_);
         _loc8_ = Math.sin(_loc21_);
         _loc10_ = Math.cos(_loc21_);
         _loc19_ = new flash.geom.Point(0,0);
         _loc15_ = this.rotate(_loc5_,_loc4_,_loc8_,_loc10_,true);
         _loc9_ = this.rotate(ball0.vx,ball0.vy,_loc8_,_loc10_,true);
         _loc7_ = this.rotate(ball1.vx,ball1.vy,_loc8_,_loc10_,true);
         _loc16_ = _loc9_.x;
         if(_loc16_ < 0)
         {
            _loc16_ = 0;
         }
         _loc23_ = _loc9_.x - _loc7_.x;
         _loc17_ = _loc9_.x - _loc7_.x;
         if(_loc9_.x > _loc7_.x)
         {
            _loc7_.x = _loc17_ + _loc9_.x;
            _loc15_.x = ball0._nRadius + ball1._nRadius + 3;
         }
         else
         {
            trace("weird  " + _loc9_.x + " 2" + _loc7_.x + " vchange:" + _loc17_ + " diff:" + _loc23_);
         }
         _loc18_ = this.rotate(_loc19_.x,_loc19_.y,_loc8_,_loc10_,false);
         _loc20_ = this.rotate(_loc15_.x,_loc15_.y,_loc8_,_loc10_,false);
         ball1._x = ball0._x + _loc20_.x;
         ball1._y = ball0._y + _loc20_.y;
         ball0._x += _loc18_.x;
         ball0._y += _loc18_.y;
         _loc22_ = this.rotate(_loc7_.x,_loc7_.y,_loc8_,_loc10_,false);
         ball1.vx = _loc22_.x;
         ball1.vy = _loc22_.y;
      }
   }
   function rotate(x, y, sin, cos, reverse)
   {
      var _loc1_ = new flash.geom.Point();
      if(reverse)
      {
         _loc1_.x = x * cos + y * sin;
         _loc1_.y = y * cos - x * sin;
      }
      else
      {
         _loc1_.x = x * cos - y * sin;
         _loc1_.y = y * cos + x * sin;
      }
      return _loc1_;
   }
   function checkPuckCollision(ball0, ball1)
   {
      var _loc9_ = ball1._x - ball0._x;
      var _loc8_ = ball1._y - ball0._y;
      var _loc20_ = Math.sqrt(_loc9_ * _loc9_ + _loc8_ * _loc8_);
      var _loc15_;
      var _loc6_;
      var _loc5_;
      var _loc11_;
      var _loc10_;
      var _loc4_;
      var _loc7_;
      var _loc19_;
      var _loc17_;
      var _loc18_;
      var _loc12_;
      var _loc13_;
      var _loc14_;
      var _loc16_;
      if(_loc20_ < ball0._width / 2 + ball1._width / 2)
      {
         airhockey.SoundController.getInstance().playMalletHitPuck();
         _loc15_ = Math.atan2(_loc8_,_loc9_);
         _loc6_ = Math.sin(_loc15_);
         _loc5_ = Math.cos(_loc15_);
         _loc11_ = {x:0,y:0};
         _loc10_ = this.rotate(_loc9_,_loc8_,_loc6_,_loc5_,true);
         _loc4_ = this.rotate(ball0.vx,ball0.vy,_loc6_,_loc5_,true);
         _loc7_ = this.rotate(ball1.vx,ball1.vy,_loc6_,_loc5_,true);
         _loc19_ = _loc4_.x - _loc7_.x;
         _loc4_.x = ((ball0.mass - ball1.mass) * _loc4_.x + 2 * ball1.mass * _loc7_.x) / (ball0.mass + ball1.mass);
         _loc7_.x = _loc19_ + _loc4_.x;
         _loc17_ = Math.abs(_loc4_.x) + Math.abs(_loc7_.x);
         _loc18_ = ball0._width / 2 + ball1._width / 2 - Math.abs(_loc11_.x - _loc10_.x);
         _loc11_.x += _loc4_.x / _loc17_ * _loc18_;
         _loc10_.x += _loc7_.x / _loc17_ * _loc18_;
         _loc12_ = this.rotate(_loc11_.x,_loc11_.y,_loc6_,_loc5_,false);
         _loc13_ = this.rotate(_loc10_.x,_loc10_.y,_loc6_,_loc5_,false);
         ball1._x = ball0._x + _loc13_.x;
         ball1._y = ball0._y + _loc13_.y;
         ball0._x += _loc12_.x;
         ball0._y += _loc12_.y;
         _loc14_ = this.rotate(_loc4_.x,_loc4_.y,_loc6_,_loc5_,false);
         _loc16_ = this.rotate(_loc7_.x,_loc7_.y,_loc6_,_loc5_,false);
         ball0.vx = _loc14_.x;
         ball0.vy = _loc14_.y;
         ball1.vx = _loc16_.x;
         ball1.vy = _loc16_.y;
      }
   }
}
