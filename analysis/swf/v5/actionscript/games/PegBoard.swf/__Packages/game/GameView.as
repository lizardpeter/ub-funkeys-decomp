class game.GameView extends arkadium.GUIPanelPegBoard
{
   var _cDM;
   var _cSCCurMusic;
   var _fnDelegateFunction;
   var _mcBgSwitcher;
   var _mcHelpWindow;
   var _sdtLevel;
   var _sdtScore;
   var _smcBoard;
   var _smcCountDown_mc;
   var _smcGameEnd;
   var _smcNextLevel;
   function GameView()
   {
      super.registerPanel(this,"GAME_VIEW");
      this._cDM = game.DataManager.getInstance();
   }
   function onInitialize()
   {
      super.showMe(true);
      game.MainRadica.getInstance()._cEventManager.addEventListener("START_GAME",mx.utils.Delegate.create(this,this.startGame));
      game.MainRadica.getInstance()._cEventManager.addEventListener("NEXT_LEVEL",mx.utils.Delegate.create(this,this.nextLevel));
      this._smcBoard.onInitialize();
   }
   function nextLevel()
   {
      game.DataManager.getInstance().nextLevel();
      this._sdtLevel.text = this._cDM.nCurLevel.toString() + "/" + this._cDM.nNumLevels.toString();
      this._smcBoard.attachPegs();
      trace(">>>>>>>>>>>>>>>>>>>>>NEXT_LEVEL");
      this._smcBoard.onLevelStart();
      this.setBackGround();
   }
   function showNLScreen()
   {
      this._smcNextLevel.showNLScreen();
   }
   function getNextLevelPanelFrame()
   {
      return this._smcNextLevel._currentframe;
   }
   function playMusic()
   {
      if(this._cSCCurMusic == undefined)
      {
         this._cSCCurMusic = game.MainRadica.getInstance()._cSoundManager.getSoundInstance("_sndBuggleMusic1");
         this._cSCCurMusic.playSound(100000);
      }
      else if(this._cSCCurMusic == game.MainRadica.getInstance()._cSoundManager.getSoundInstance("_sndBuggleMusic1"))
      {
         this._cSCCurMusic.stopSound();
         this._cSCCurMusic = game.MainRadica.getInstance()._cSoundManager.getSoundInstance("_sndBuggleMusic2");
         this._cSCCurMusic.playSound(100000);
      }
      else
      {
         this._cSCCurMusic.stopSound();
         this._cSCCurMusic = game.MainRadica.getInstance()._cSoundManager.getSoundInstance("_sndBuggleMusic1");
         this._cSCCurMusic.playSound(100000);
      }
   }
   function stopMusic()
   {
      this._cSCCurMusic.stopSound();
   }
   function setBackGround()
   {
      var _loc3_;
      var _loc4_;
      _loc4_ = "_level" + String(this._cDM.nCurLevel);
      _loc3_ = this._cDM._oDataObj[_loc4_];
      var _loc2_;
      _loc2_ = Number(_loc3_.xBackGround.attributes.backGround);
      this._mcBgSwitcher.gotoAndStop(_loc2_);
   }
   function startGame()
   {
      this._fnDelegateFunction = mx.utils.Delegate.create(this,this.onEndLoaded);
      game.MainRadica.getInstance()._cEventManager.addEventListener("END_LOADED",this._fnDelegateFunction);
      super.showMe(true);
      this._smcBoard.onReset();
      this._smcCountDown_mc.gotoAndPlay(2);
      this._smcBoard._smcNextBall.initOnNewLevel();
      this._mcHelpWindow.initOnStart();
   }
   function setScore(nScore)
   {
      game.DataManager.getInstance().setScore(nScore);
      this._sdtScore.text = nScore.toString();
   }
   function endGame()
   {
      this._smcGameEnd.endGame();
   }
   function onEndLoaded()
   {
      super.showMe(false);
      game.MainRadica.getInstance()._cEventManager.removeEventListener("END_LOADED",this._fnDelegateFunction);
   }
   function pressAddBall()
   {
      this._smcBoard.attachBall();
   }
   function screenReady()
   {
      this._smcCountDown_mc._visible = false;
      game.MainRadica.getInstance()._cEventManager.broadcastMessage("NEXT_LEVEL");
   }
}
