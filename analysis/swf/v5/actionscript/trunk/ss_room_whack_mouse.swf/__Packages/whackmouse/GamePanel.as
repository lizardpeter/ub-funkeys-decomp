class whackmouse.GamePanel extends _arkadium_eek.GUIPanel
{
   var _aFreeHoles;
   var _aMouseList;
   var _aPawList;
   var _bDogShowing;
   var _bGamePaused;
   var _nLastRelease;
   var _nLives;
   var _nReleaseTime;
   var _parent;
   var _sbtContinue;
   var _sbtHelp;
   var _sbtSoundOff;
   var _sbtSoundOn;
   var _smcCat1;
   var _smcCat2;
   var _smcCat3;
   var _smcCountDown;
   var _stxRound;
   var _stxScore;
   var chatStatus;
   var exit_btn;
   var mc_winLights;
   var onEnterFrame;
   var root;
   function GamePanel()
   {
      super.registerPanel(this,"GAME_PANEL");
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT",""));
      this.chatStatus = this.root.toolBar_mc.chatMng_mc.getStatus();
      this.root.toolBar_mc.chatMng_mc.setStatus(2);
   }
   function onInitialize()
   {
      trace("game Panel onInitialize");
      whackmouse.EventBroadcaster.getInstance().addEventListener("NEW_GAME",mx.utils.Delegate.create(this,this.newGame));
      whackmouse.EventBroadcaster.getInstance().addEventListener("NEW_ROUND",mx.utils.Delegate.create(this,this.newRound));
      whackmouse.EventBroadcaster.getInstance().addEventListener("RESUME_FROM_HELP",mx.utils.Delegate.create(this,this.resumeFromHelp));
      var _loc3_ = 8;
      this._aPawList = new Array(_loc3_);
      this._aMouseList = new Array(_loc3_);
      this._aFreeHoles = new Array(_loc3_);
      var _loc4_ = [null,null,1,null,3,1,3,2];
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this["_smcHole" + _loc2_].onInitialize(_loc2_);
         this["_smcPaw" + _loc2_].onInitialize(_loc2_,this["_smcCat" + _loc4_[_loc2_]]);
         this["_smcMouse" + _loc2_].onInitialize(_loc2_);
         this._aPawList[_loc2_] = this["_smcPaw" + _loc2_];
         this._aMouseList[_loc2_] = this["_smcMouse" + _loc2_];
         this._aFreeHoles[_loc2_] = _loc2_;
         _loc2_ = _loc2_ + 1;
      }
      this._sbtContinue.onPress = mx.utils.Delegate.create(this,this.endRound);
      this._sbtHelp.onRelease = function()
      {
         this._parent.game_showHelp();
         whackmouse.SoundController.getInstance().playButtonClick();
      };
      this._sbtHelp.onRollOver = function()
      {
         whackmouse.SoundController.getInstance().playButtonRollOver();
      };
      this._sbtSoundOn.onRelease = function()
      {
         whackmouse.SoundController.getInstance().playButtonClick();
         this._parent.toggleSound(false);
      };
      this._sbtSoundOn.onRollOver = function()
      {
         whackmouse.SoundController.getInstance().playButtonRollOver();
      };
      this._sbtSoundOff.onRelease = function()
      {
         this._parent.toggleSound(true);
      };
      this.exit_btn.onRelease = mx.utils.Delegate.create(this,this.onExitRelease);
      this.toggleSound(whackmouse.DataManager.getInstance().isSoundOn());
   }
   function onExitRelease()
   {
      whackmouse.EventBroadcaster.getInstance().EventBroadcasterRESET();
      whackmouse.DataManager.getInstance().DataManagerRESET();
      whackmouse.Main.getInstance().MainRESET();
      whackmouse.SoundController.getInstance().SoundControllerRESET();
      this.root.toolBar_mc.chatMng_mc.setStatus(this.chatStatus);
      this.root.toolBar_mc._visible = true;
      this.root.screenMng_mc.closeScreen(this._parent._parent._parent);
   }
   function toggleSound(bOn)
   {
      this._sbtSoundOn._visible = bOn;
      this._sbtSoundOff._visible = !bOn;
      whackmouse.DataManager.getInstance().setSoundOption(bOn);
      whackmouse.SoundController.getInstance().turnSoundOn();
   }
   function onKeyDown()
   {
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
   function newGame(oEvent)
   {
      whackmouse.DataManager.getInstance().newGame();
      this._nLives = 6;
      this.updateCheeseLives();
      this.newRound();
      trace("game panel new game");
      super.showMe(true);
   }
   function newRound()
   {
      trace("game panel new round");
      this.mc_winLights.play();
      whackmouse.DataManager.getInstance().newRound();
      this._stxScore.text = whackmouse.DataManager.getInstance().getScore(true).toString();
      this._stxRound.text = String(whackmouse.DataManager.getInstance().getCurrentLevel());
      this._nReleaseTime = whackmouse.DataManager.getInstance().getReleaseTime();
      var _loc2_ = 0;
      while(_loc2_ < this._aMouseList.length)
      {
         this._aMouseList[_loc2_].newRound();
         _loc2_ = _loc2_ + 1;
      }
      this._bDogShowing = false;
      this._smcCountDown.gotoAndPlay(1);
      this._smcCountDown._visible = true;
      this._sbtHelp._visible = false;
      this.onEnterFrame = this.monitorCountdown;
   }
   function monitorCountdown()
   {
      if(this._smcCountDown._currentframe == this._smcCountDown._totalframes)
      {
         this.onEnterFrame = undefined;
         this._sbtHelp._visible = true;
         this._smcCountDown._visible = false;
         this._smcCountDown.stop();
         this.startGame();
      }
   }
   function startGame()
   {
      this._nLastRelease = this._nReleaseTime;
      Key.addListener(this);
      this.unpauseGame();
   }
   function monitorMouseRelease()
   {
      if(getTimer() - this._nLastRelease >= this._nReleaseTime)
      {
         if(whackmouse.DataManager.getInstance().moreMice())
         {
            this.releaseMouse();
            this._nLastRelease = getTimer();
         }
         else
         {
            this.onEnterFrame = undefined;
         }
      }
   }
   function releaseMouse()
   {
      var _loc2_;
      if(this._aFreeHoles.length > 0)
      {
         _loc2_ = this._aFreeHoles.splice(_arkadium_eek.Utility.getRandom(0,this._aFreeHoles.length - 1),1)[0];
         this._aMouseList[_loc2_].releaseMouse();
      }
   }
   function endRound()
   {
      this.mc_winLights.play();
      this.pauseGame();
      Key.removeListener(this);
      if(whackmouse.DataManager.getInstance().moreLevels())
      {
         whackmouse.SoundController.getInstance().stopThemeMusic();
         whackmouse.SoundController.getInstance().playRoundWin();
         whackmouse.EventBroadcaster.getInstance().broadcastMessage("SHOW_ROUND");
      }
      else
      {
         whackmouse.EventBroadcaster.getInstance().broadcastMessage("SHOW_WIN");
      }
   }
   function endGame()
   {
      this.pauseGame();
      Key.removeListener(this);
      whackmouse.EventBroadcaster.getInstance().broadcastMessage("SHOW_LOSE");
   }
   function game_showHelp()
   {
      this.pauseGame();
      Key.removeListener(this);
      whackmouse.EventBroadcaster.getInstance().broadcastMessage("SHOW_HELP");
   }
   function resumeFromHelp()
   {
      this.unpauseGame();
      Key.addListener(this);
   }
   function pauseGame()
   {
      trace("PAUSE");
      this._bGamePaused = true;
      this.onEnterFrame = undefined;
      whackmouse.EventBroadcaster.getInstance().broadcastMessage("PAUSE_GAME");
   }
   function unpauseGame()
   {
      this._bGamePaused = false;
      this.onEnterFrame = this.monitorMouseRelease;
      whackmouse.EventBroadcaster.getInstance().broadcastMessage("UNPAUSE_GAME");
   }
   function holePressed(nIndex)
   {
      if(this._bGamePaused)
      {
         return undefined;
      }
      if(this._bDogShowing)
      {
         return undefined;
      }
      if(this._aMouseList[nIndex].waitingInIdle())
      {
         if(!this._aMouseList[nIndex].waitingForPaw())
         {
            this._aMouseList[nIndex].waitForPawHit();
            this._aPawList[nIndex].releasePaw(this["_smcHole" + nIndex]);
         }
      }
      if(this._aMouseList[nIndex].cheeseShowing())
      {
         if(!this._aMouseList[nIndex].cheeseTaken())
         {
            this._aMouseList[nIndex].waitForCheeseGrab();
            this._aPawList[nIndex].releasePaw(this["_smcHole" + nIndex]);
         }
      }
   }
   function performHit(nIndex)
   {
      this._aMouseList[nIndex].performHit();
      this._stxScore.text = whackmouse.DataManager.getInstance().getScore(true).toString();
   }
   function mouseReturnedToHole(nIndex, bMissed)
   {
      if(bMissed)
      {
         this.loseLife();
      }
      this._aFreeHoles.push(nIndex);
      if(!whackmouse.DataManager.getInstance().moreMice() && this._aFreeHoles.length == 8)
      {
         this.endRound();
      }
   }
   function loseLife()
   {
      whackmouse.SoundController.getInstance().playCheeseLose();
      if(this._nLives == 0)
      {
         this.endGame();
         return undefined;
      }
      this._nLives = this._nLives - 1;
      this.updateCheeseLives();
   }
   function gainLife()
   {
      whackmouse.SoundController.getInstance().playCheeseHit();
      if(this._nLives == 6)
      {
         return undefined;
      }
      this._nLives = this._nLives + 1;
      this.updateCheeseLives();
   }
   function updateCheeseLives()
   {
      var _loc2_ = 0;
      while(_loc2_ < 6)
      {
         this["_smcCheese" + _loc2_]._visible = _loc2_ <= this._nLives - 1;
         _loc2_ = _loc2_ + 1;
      }
   }
   function trapHit(nIndex)
   {
      this.loseLife();
      this["_smcPaw" + nIndex].showHurtPaw(true);
   }
   function dogHit(nIndex)
   {
      trace("DOG HIT");
      var _loc2_ = 0;
      while(_loc2_ < 8)
      {
         this["_smcHole" + _loc2_].dogShowing(true);
         _loc2_ = _loc2_ + 1;
      }
      this._smcCat1.seeDog(true);
      this._smcCat2.seeDog(true);
      this._smcCat3.seeDog(true);
      this._bDogShowing = true;
   }
   function dogLeft(nIndex)
   {
      this._smcCat1.seeDog(false);
      this._smcCat2.seeDog(false);
      this._smcCat3.seeDog(false);
   }
   function catsBack()
   {
      var _loc2_ = 0;
      while(_loc2_ < 8)
      {
         this["_smcHole" + _loc2_].dogShowing(false);
         _loc2_ = _loc2_ + 1;
      }
      this._bDogShowing = false;
   }
}
