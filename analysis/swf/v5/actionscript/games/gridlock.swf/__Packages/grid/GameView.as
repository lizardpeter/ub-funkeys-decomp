class grid.GameView extends arkadium.GUIPanel
{
   var BGF_mc;
   var OptionsPanel;
   var _cSCCurMusic;
   var _endFlag;
   var _fnDelegateFunction;
   var _parent;
   var _sbtEndGame;
   var _smcBoard;
   var _stxScore;
   var attachMovie;
   var currFrame;
   var gameOver_mc;
   var interfase_mc;
   var mcHead;
   var mcHelp;
   var mcLevelPlakard;
   var mcMaska;
   var numRound;
   var onEnterFrame;
   var options_mc;
   var pauseGame;
   var pauseGameDuration;
   var timeBeg;
   var timeBegT;
   var timer;
   function GameView()
   {
      super.registerPanel(this,"GAME_VIEW");
      this.scoresField();
      this._sbtEndGame.onRelease = function()
      {
         this._parent.endGame();
      };
      this._sbtEndGame.onRollOver = function()
      {
         grid.Main.getInstance()._cSoundManager.rolloverSoundStart();
      };
   }
   function onInitialize()
   {
      this.pauseGame = false;
      this.numRound = 2;
      this._endFlag = false;
      grid.Main.getInstance()._cEventManager.addEventListener("START_GAME",mx.utils.Delegate.create(this,this.startGame));
      grid.Main.getInstance()._cEventManager.addEventListener("RESTART_GAME",mx.utils.Delegate.create(this,this.restartGame));
      grid.Main.getInstance()._cEventManager.addEventListener("SHOW_ROUND_PLACAT",mx.utils.Delegate.create(this,this.playRoundPlakard));
      grid.Main.getInstance()._cEventManager.addEventListener("CREATE_TIME_BECK",mx.utils.Delegate.create(this,this.createTimeBeg));
      grid.Main.getInstance()._cEventManager.addEventListener("PRESS_HELP",mx.utils.Delegate.create(this,this.pauseForRadicasHelp));
      grid.Main.getInstance()._cEventManager.addEventListener("SCORES_FIELD",mx.utils.Delegate.create(this,this.scoresField));
      grid.Main.getInstance()._cEventManager.addEventListener("RUN_TIMER",mx.utils.Delegate.create(this,this.runTimer));
      grid.Main.getInstance()._cEventManager.addEventListener("PAUSE_FOLSE",mx.utils.Delegate.create(this,this.pauseFalse));
      grid.Main.getInstance()._cEventManager.addEventListener("RETURN_TIMEBEGT",mx.utils.Delegate.create(this,this.returnTimeBegT));
      this._smcBoard.onInitialize();
      this.mcHelp.initOnStart();
      this.OptionsPanel.btnReset.onRollOver = function()
      {
         grid.Main.getInstance()._cSoundManager.rolloverSoundStart();
      };
      this.mcHelp.btnHelp.onRollOver = function()
      {
         grid.Main.getInstance()._cSoundManager.rolloverSoundStart();
      };
      this.OptionsPanel.btnReset.onRelease = function()
      {
         grid.CLevelManager.getInstance().returnCurrLevel();
      };
      this.options_mc._smcMusicBtn.onInitialize(grid.Main.getInstance()._cSoundManager);
      this.options_mc._smcSoundBtn.onInitialize(grid.Main.getInstance()._cSoundManager);
   }
   function startGame()
   {
      this._cSCCurMusic.playSound(100000);
      this.timeBeg = 0;
      grid.Main.getInstance().timeBeg = this.timeBeg;
      grid.Main.getInstance().score = 0;
      this._fnDelegateFunction = mx.utils.Delegate.create(this,this.onEndLoaded);
      grid.Main.getInstance()._cEventManager.addEventListener("END_LOADED",this._fnDelegateFunction);
      super.showMe(true);
      this._smcBoard.onReset();
      var _loc4_;
      var _loc5_;
      var _loc3_;
      if(grid.Main.getInstance().toD)
      {
         this.mcLevelPlakard.swapDepths(1000000);
         this.mcLevelPlakard.play();
         this.OptionsPanel._x = 613;
         this.OptionsPanel._y = 372;
         this.mcHelp._x = 710;
         this.mcHelp._y = 515;
         _loc4_ = this.attachMovie("HeadWithLight","mcHead",99999999999999);
         _loc4_._x = 460;
         _loc4_._y = 114.5;
         this.BGF_mc.gotoAndStop(2);
         this.mcMaska.gotoAndStop(2);
      }
      else
      {
         _loc5_ = this.attachMovie("foreignBG_mc","bgForeing_mc",100000);
         _loc5_._x = 0;
         _loc5_._y = 107;
         _loc3_ = this.attachMovie("interface","interfase_mc",100001);
         _loc3_._x = 0;
         _loc3_._y = 0;
         _loc3_.level_txt.text = "Level 1";
         _loc3_.btnHelp.onRelease = mx.utils.Delegate.create(this,this.onClickHelp);
         _loc3_.btnOptions.onRelease = mx.utils.Delegate.create(this,this.onClickOptions);
         _loc3_.btnQuite.onRelease = mx.utils.Delegate.create(this,this.onClickQuite);
      }
      this.runTimer();
      this.gameOver_mc.swapDepths(100002);
      grid.Main.getInstance()._cSoundManager.Piano_SwayStart();
      this.scoresField();
   }
   function pauseFalse()
   {
      this.pauseGameFun(false);
   }
   function scoresField()
   {
      if(grid.Main.getInstance().toD)
      {
         this.OptionsPanel._stxScore.text = grid.Main.getInstance().score;
      }
      else
      {
         this.interfase_mc.score_txt.text = grid.Main.getInstance().score;
      }
   }
   function onClickHelp()
   {
      trace("onClickHelp");
      if(this.pauseGame)
      {
         return undefined;
      }
      var _loc2_ = this.attachMovie("help_mc","help_mc",100005);
      _loc2_._x = 150;
      _loc2_._y = 48;
      this.pauseGameFun(true);
   }
   function onClickOptions()
   {
      trace("onClickOptions");
      if(this.pauseGame)
      {
         return undefined;
      }
      this.options_mc._x = 215;
      this.options_mc._y = 30;
      this.pauseGameFun(true);
   }
   function onClickQuite()
   {
      trace("onClickQuite");
      if(this.pauseGame)
      {
         return undefined;
      }
      this.pauseGameFun(true);
      var _loc2_ = this.attachMovie("quitPopup_mc","quitPopup_mc",100007);
      _loc2_._x = 153;
      _loc2_._y = 30;
   }
   function pauseGameFun(bool)
   {
      this.pauseGame = bool;
      this.pauseTimer(bool);
      trace("pauseGame::" + this.pauseGame);
   }
   function playRoundPlakard()
   {
      if(grid.Main.getInstance().toD)
      {
         this.createTimeBeg();
         this.mcLevelPlakard._txtRound = this.numRound;
         this.mcLevelPlakard.play();
         this.numRound++;
      }
      else
      {
         trace("~~~~~~~~~~~~~" + this.numRound + " 11111 " + this.interfase_mc.level_txt);
         this.interfase_mc.level_txt.text = "Level " + this.numRound;
         this.numRound++;
      }
   }
   function restartGame()
   {
      trace("restartGame");
      grid.Main.getInstance().score = 0;
      this.scoresField();
      grid.Main.getInstance()._cSoundManager.Piano_SwayStart();
      super.showMe(true);
      this._smcBoard.onReset();
      grid.CLevelManager.getInstance().createLevelAfterRestart();
      grid.CControlsManager.getMainManager().restartGame();
      this.runTimer();
      var _loc4_;
      var _loc3_;
      if(grid.Main.getInstance().toD)
      {
         this.numRound = 1;
         this.playRoundPlakard();
      }
      else
      {
         _loc4_ = this.attachMovie("foreignBG_mc","bgForeing_mc",100000);
         _loc4_._x = 0;
         _loc4_._y = 107;
         _loc3_ = this.attachMovie("interface","interfase_mc",100001);
         _loc3_._x = 0;
         _loc3_._y = 0;
         _loc3_.btnHelp.onRelease = mx.utils.Delegate.create(this,this.onClickHelp);
         _loc3_.btnOptions.onRelease = mx.utils.Delegate.create(this,this.onClickOptions);
         _loc3_.btnQuite.onRelease = mx.utils.Delegate.create(this,this.onClickQuite);
      }
   }
   function setScore(nScore)
   {
      this._stxScore.text = nScore.toString();
      grid.DataManager.getInstance().setScore(grid.Main.getInstance().score);
   }
   function endGame()
   {
      this.numRound = 2;
      this._endFlag = true;
      this.mcHead.removeMovieClip();
      this.OptionsPanel.removeMovieClip();
      super.showMe(false);
      var _loc4_;
      var _loc3_;
      if(grid.Main.getInstance().toD)
      {
         _loc4_ = grid.Main.getInstance().score;
         _loc3_ = grid.Main.getInstance()._smcMyStage;
         trace("???????MC" + _loc3_);
         _loc3_._parent.gameOver(_loc4_);
         grid.Main.removeInstance();
         Trace.info("sccore  " + grid.CControlsManager.getMainManager().sco);
         grid.CControlsManager.getMainManager().sco = 0;
         grid.Main.getInstance().timeBeg = 0;
      }
   }
   function onEndLoaded()
   {
      super.showMe(false);
      grid.Main.getInstance()._cEventManager.removeEventListener("END_LOADED",this._fnDelegateFunction);
   }
   function pauseForRadicasHelp()
   {
      this.pauseGameFun(true);
   }
   function gamePause(_flag)
   {
      this.pauseGameFun(_flag);
   }
   function createTimeBeg()
   {
      this.timeBeg = getTimer();
      this.timeBegT = this.timeBeg;
      grid.Main.getInstance().timeBeg = this.timeBeg;
      Trace.info("timeBeg:: " + this.timeBeg);
      return this.timeBegT;
   }
   function createTimer()
   {
      this.createTimeBeg();
      this.pauseGameDuration = 0;
      this.onEnterFrame = function()
      {
         if(this.pauseGame)
         {
            return undefined;
         }
         var _loc2_ = (getTimer() - this.timeBegT) / 1000;
         grid.Main.getInstance().timeBeg = this.timeBeg;
         if(_loc2_ >= grid.Main.getInstance().timerTime)
         {
            this.stopTimer();
            return undefined;
         }
         var _loc4_ = Math.floor((grid.Main.getInstance().timerTime - _loc2_) / 60);
         var _loc3_ = Math.floor((grid.Main.getInstance().timerTime - _loc2_) % 60);
         if(_loc3_ > 9)
         {
            this.OptionsPanel.timer.time_txt.text = String(_loc4_) + " : " + String(_loc3_);
         }
         else
         {
            this.OptionsPanel.timer.time_txt.text = String(_loc4_) + " : " + ("0" + String(_loc3_));
         }
         if(!grid.Main.getInstance().toD)
         {
            this.currFrame = Math.floor(_loc2_ * 140 / grid.Main.getInstance().timerTime);
            this.interfase_mc.timer_mc.gotoAndStop(this.currFrame);
         }
      };
   }
   function pauseTimer(bool)
   {
      if(bool)
      {
         this.pauseGameDuration = getTimer();
         Trace.info("openhelp " + this.timeBegT + "/" + this.pauseGameDuration);
      }
      else
      {
         this.timeBegT += getTimer() - this.pauseGameDuration;
         Trace.info("clocehelp " + this.timeBegT + "/" + this.pauseGameDuration);
      }
   }
   function stopTimer()
   {
      delete this.onEnterFrame;
      this.pauseGame = false;
      if(grid.Main.getInstance().toD)
      {
         grid.CLevelManager.getInstance().clearObstacles();
         this.endGame();
         this.OptionsPanel.timer.time_txt.text = "0.00";
      }
      else
      {
         this.interfase_mc.timer_mc.time_txt.text = grid.Main.getInstance().timerTime;
         this.interfase_mc.timer_mc.gotoAndStop(140);
         this.interfase_mc._y = -800;
         delete this.timer.onEnterFrame;
         this.timer.removeMovieClip();
         this.interfase_mc.timer_mc.gotoAndStop(1);
         this.interfase_mc.timer_mc.time_txt.text = "0.00";
         this.currFrame = 1;
         this.endGame();
      }
   }
   function runTimer()
   {
      trace("RunTimer::" + grid.Main.getInstance().timerTime);
      this.createTimer();
   }
   function gameOver()
   {
      this.gameOver_mc._x = 0;
      this.gameOver_mc._y = 0;
   }
   function returnTimeBegT()
   {
      trace("zzzzzzz " + this.timeBegT + " / " + grid.Main.getInstance().timerTime);
      if(this.pauseGameDuration != 0)
      {
         grid.Main.getInstance().timeBeg = grid.Main.getInstance().timeBeg - (getTimer() - this.pauseGameDuration);
         this.pauseGameDuration = 0;
      }
   }
}
