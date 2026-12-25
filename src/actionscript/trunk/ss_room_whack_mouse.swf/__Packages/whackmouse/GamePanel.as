class whackmouse.GamePanel extends _arkadium_eek.GUIPanel
{
   function GamePanel()
   {
      super.registerPanel(this, "GAME_PANEL");
      this.root = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT", ""));
      this.chatStatus = this.root.toolBar_mc.chatMng_mc.getStatus();
      this.root.toolBar_mc.chatMng_mc.setStatus(2);
   }
   function onInitialize()
   {
      trace("game Panel onInitialize");
      whackmouse.EventBroadcaster.getInstance().addEventListener("NEW_GAME", mx.utils.Delegate.create(this, this.newGame));
      whackmouse.EventBroadcaster.getInstance().addEventListener("NEW_ROUND", mx.utils.Delegate.create(this, this.newRound));
      whackmouse.EventBroadcaster.getInstance().addEventListener("RESUME_FROM_HELP", mx.utils.Delegate.create(this, this.resumeFromHelp));
      var _loc3_ = 8;
      this._aPawList = new Array(_loc3_);
      this._aMouseList = new Array(_loc3_);
      this._aFreeHoles = new Array(_loc3_);
      var _loc4_ = [null, null, 1, null, 3, 1, 3, 2];
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         this["_smcHole" + _loc2_].onInitialize(_loc2_);
         this["_smcPaw" + _loc2_].onInitialize(_loc2_, this["_smcCat" + _loc4_[_loc2_]]);
         this["_smcMouse" + _loc2_].onInitialize(_loc2_);
         this._aPawList[_loc2_] = this["_smcPaw" + _loc2_];
         this._aMouseList[_loc2_] = this["_smcMouse" + _loc2_];
         this._aFreeHoles[_loc2_] = _loc2_;
      }
      this._sbtContinue.onPress = mx.utils.Delegate.create(this, this.endRound);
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
      this.exit_btn.onRelease = mx.utils.Delegate.create(this, this.onExitRelease);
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
      for(var _loc2_ = 0; _loc2_ < this._aMouseList.length; _loc2_++)
      {
         this._aMouseList[_loc2_].newRound();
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
      if(this._aFreeHoles.length > 0)
      {
         _loc2_ = this._aFreeHoles.splice(_arkadium_eek.Utility.getRandom(0, this._aFreeHoles.length - 1), 1)[0];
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
         return;
      }
      if(this._bDogShowing)
      {
         return;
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
         return;
      }
      this._nLives--;
      this.updateCheeseLives();
   }
   function gainLife()
   {
      whackmouse.SoundController.getInstance().playCheeseHit();
      if(this._nLives == 6)
      {
         return;
      }
      this._nLives++;
      this.updateCheeseLives();
   }
   function updateCheeseLives()
   {
      for(var _loc2_ = 0; _loc2_ < 6; _loc2_++)
      {
         this["_smcCheese" + _loc2_]._visible = _loc2_ <= this._nLives - 1;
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
      for(var _loc2_ = 0; _loc2_ < 8; _loc2_++)
      {
         this["_smcHole" + _loc2_].dogShowing(true);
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
      for(var _loc2_ = 0; _loc2_ < 8; _loc2_++)
      {
         this["_smcHole" + _loc2_].dogShowing(false);
      }
      this._bDogShowing = false;
   }
}
