class grid.CMain
{
   var __TTT;
   var _allScore;
   var _cblnPause;
   var _mcLoaderSoundManager;
   var difficulty;
   var gameStage;
   var levPoints;
   var mcHelp;
   var nT;
   var roundText;
   var sco;
   var score;
   function CMain(owner)
   {
      trace("345345345");
      grid.CControlsManager.setOwner(owner);
      this.initialize();
      this.sco = 0;
      Trace.info("sco " + this.sco);
      this.score = 0;
      this._cblnPause = false;
      this.difficulty = 1;
   }
   function onReleaseReset(Void)
   {
      trace("Reset");
   }
   function setScore(as)
   {
      this.score = as;
      this.sco += this.score;
      Trace.info("add score " + this.sco + "as " + as);
      grid.Main.getInstance().score = this.sco;
      grid.Main.getInstance()._cEventManager.broadcastMessage("SCORES_FIELD");
   }
   function getScore()
   {
      return this.score;
   }
   function initialize()
   {
      trace("~~~~CMainInit");
      this.gameStage = new grid.CGameManager();
      grid.Main.getInstance().bonus = 0;
      this.gameStage.level.currentLevel = 0;
      this.__TTT = grid.Main.getInstance().timeBeg;
      grid.Main.getInstance().score = 0;
      this.score = 0;
      this.roundText = 1;
   }
   function restartGame()
   {
      trace("~~~restartGame");
      grid.Main.getInstance().bonus = 0;
      grid.Main.getInstance().score = 0;
      this.score = 0;
      this.sco = 0;
      this.roundText = 1;
   }
   function showTimeBonus()
   {
      grid.Main.getInstance()._cSoundManager.Piano_SwayStop();
      grid.Main.getInstance()._cSoundManager.winStart();
      var _loc2_ = (getTimer() - grid.Main.getInstance().timeBeg) / 1000;
      grid.Main.getInstance().bonus = Math.floor((grid.Main.getInstance().timerTime - _loc2_) * grid.CXML.getLevelBonusPointsById(this.gameStage.level.xmlLevelNum));
      this.levPoints = grid.CXML.getLevelPointsById(this.gameStage.level.xmlLevelNum);
      trace("Main.getInstance().bonus " + grid.Main.getInstance().bonus);
      grid.CControlsManager.getOwner().attachMovie("bonus_mc","bonus_mc",100025);
      grid.CControlsManager.getOwner().bonus_mc._x = 200;
      grid.CControlsManager.getOwner().bonus_mc._y = 200;
      if(grid.Main.getInstance().bonus < 0)
      {
         grid.Main.getInstance().bonus = grid.Main.getInstance().bonus * -1;
      }
      grid.CControlsManager.getOwner().bonus_mc.mcAnimPoints.bonusTxt.text = grid.Main.getInstance().bonus;
      grid.CControlsManager.getOwner().bonus_mc.levelFinish_mc.bonusTxt.text = grid.Main.getInstance().bonus;
      grid.CControlsManager.getOwner().bonus_mc.levelFinish_mc.scoreStringTxt.text = this.levPoints;
      this._allScore = grid.Main.getInstance().bonus + this.levPoints;
      grid.CControlsManager.getOwner().bonus_mc.levelFinish_mc.scoreAll.text = this._allScore;
      var _loc3_ = "Level " + this.roundText + " Complete";
      grid.CControlsManager.getOwner().bonus_mc.levelFinish_mc.levelString.text = _loc3_;
      this.roundText = this.roundText + 1;
      grid.CControlsManager.getOwner().bonus_mc.von.onRelease = mx.utils.Delegate.create(this,this.onKlickBtnContinue);
   }
   function onKlickBtnContinue()
   {
      trace("onKlickBtnContinue");
      grid.Main.getInstance()._cEventManager.broadcastMessage("SHOW_ROUND_PLACAT");
      this.levelComplete();
      this.nextLevel();
      this.setScore(this._allScore);
      grid.CControlsManager.getOwner().bonus_mc.removeMovieClip();
   }
   function levelComplete()
   {
      trace("LevelComplete");
      grid.CControlsManager.getOwner().interfase_mc.timer_mc.gotoAndStop(1);
      this.levPoints = grid.CXML.getLevelPointsById(this.gameStage.level.xmlLevelNum);
      grid.CControlsManager.getOwner().scoreString = this.levPoints;
      grid.Main.getInstance().timeBeg = grid.Main.getInstance().timeBeg - this.__TTT;
      grid.Main.getInstance()._cEventManager.broadcastMessage("RETURN_TIMEBEGT");
      Trace.info("__TTT " + this.__TTT + " / " + grid.Main.getInstance().timeBeg);
      var _loc2_ = grid.Main.getInstance().timeBeg / 1000;
      if(grid.Main.getInstance().toD)
      {
         if(this.nT == undefined)
         {
            this.nT = 0;
         }
         grid.CControlsManager.getOwner().bonus = Math.floor((grid.Main.getInstance().timerTime - _loc2_ + this.nT) * grid.CXML.getLevelBonusPointsById(this.gameStage.level.currentLevel - 1));
         if(grid.CControlsManager.getOwner().bonus < 0)
         {
            grid.CControlsManager.getOwner().bonus = - grid.CControlsManager.getOwner().bonus;
         }
         Trace.info("timeBonus = " + grid.Main.getInstance().timeBeg + "  " + _loc2_ + " " + this.nT + "  " + (grid.Main.getInstance().timerTime + _loc2_ - this.nT));
         trace("Main.getInstance().timerTime " + grid.Main.getInstance().timerTime);
         this.nT = _loc2_;
         Trace.info("CControlsManager.getOwner().bonus" + grid.CControlsManager.getOwner().bonus);
         this.setScore(grid.CControlsManager.getOwner().bonus + this.levPoints);
      }
      grid.CControlsManager.getOwner().scoreAll = grid.CControlsManager.getOwner().bonus + this.levPoints;
      grid.CControlsManager.getOwner().bonus = "+" + grid.CControlsManager.getOwner().bonus;
      this.gameStage.level.clearObstacles();
      if(this.gameStage.level.currentLevel >= grid.CXML.getLevelsCount())
      {
         grid.CControlsManager.getOwner().stopTimer();
         grid.CControlsManager.getOwner().gameOver();
         return undefined;
      }
   }
   function showRound()
   {
      trace("zzz=" + this.gameStage.level.currentLevel);
      var _loc2_ = this.gameStage.level.currentLevel;
      return _loc2_;
   }
   function nextLevel()
   {
      grid.Main.getInstance()._cSoundManager.Piano_SwayStart();
      grid.Main.getInstance()._cEventManager.broadcastMessage("PAUSE_FOLSE");
      this.gameStage.level.nextLevel();
   }
   function getSoundManager()
   {
      return this._mcLoaderSoundManager;
   }
   function playHelp()
   {
      if(this.mcHelp._currentframe == 1)
      {
         trace("HELPPPPPP");
         this.mcHelp.play();
         this._cblnPause = true;
      }
   }
}
