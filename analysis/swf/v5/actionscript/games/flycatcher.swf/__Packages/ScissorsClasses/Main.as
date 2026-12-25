class ScissorsClasses.Main
{
   var BGDepth;
   var BoardDepth;
   var BoardPaperDepth;
   var BoardPaperMask;
   var BonusDepth;
   var COVERDepth;
   var DrawPathDepth;
   var DrawPathLineDepth;
   var LoaderImage;
   var LoadingMessageDepth;
   var MessageBoardDepth;
   var PathBDdepth;
   var PathLDepth;
   var RulesDepth;
   var X0;
   var Y0;
   var bPause;
   var bTypeMode;
   var blnGameOver;
   var coverWindowDepth;
   var gridDepth;
   var levelPathXML;
   var nAllGrid;
   var nCuttingPieceDepth;
   var nEnemyHolderDepth;
   var nLives;
   var nQixDepth;
   var nScore;
   var oBonus;
   var oEnemyWalker;
   var oLevel;
   var oTimer;
   var puzzlePathXML;
   var root;
   var shadowdepth;
   var squreMaskDepth;
   function Main(_app)
   {
      this.root = _app;
      this.levelPathXML = "CutItOut_levels.xml";
      this.puzzlePathXML = "CutItOut_puzzles.xml";
      this.RulesDepth = 196000;
      this.MessageBoardDepth = 9500;
      this.LoadingMessageDepth = 9700;
      this.BoardDepth = 4900;
      this.PathLDepth = 5100;
      this.BoardPaperDepth = 4905;
      this.nQixDepth = 9000;
      this.COVERDepth = 4000;
      this.BGDepth = 1000;
      this.shadowdepth = 1001;
      this.gridDepth = 4500;
      this.DrawPathDepth = 4800;
      this.squreMaskDepth = 4100;
      this.DrawPathLineDepth = 5000;
      this.BoardPaperMask = 8000;
      this.PathBDdepth = 4700;
      this.BonusDepth = 8111;
      this.nCuttingPieceDepth = 6000;
      this.coverWindowDepth = 5950;
      this.nEnemyHolderDepth = 8555;
   }
   function init(Void)
   {
      this.bPause = false;
      this.bTypeMode = false;
      this.nScore = 0;
      this.nLives = 3;
      this.Y0 = 65;
      this.X0 = 48;
      this.oTimer = new ScissorsClasses.Timer(this);
      this.oLevel = new ScissorsClasses.Level(this);
      this.oLevel.init();
      this.oBonus = new ScissorsClasses.Bonus(this);
      this.LoaderImage = this.root.createEmptyMovieClip("bg",this.BGDepth);
      this.root.createEmptyMovieClip("EnemyHolder",this.nEnemyHolderDepth);
      this.oEnemyWalker = new ScissorsClasses.Enemies(this);
      this.root.messageBoardMc._visible = false;
      this.oLevel.setLevel(0);
      this.root.gamePause = UtilsClasses.DelegateX.create(this,this.setPause);
   }
   function displayTime(_Time)
   {
      this.root.tfTimer.text = _Time;
   }
   function displayScore(_Score)
   {
      this.root.tfScore.text = _Score;
   }
   function startGame(Void)
   {
      this.blnGameOver = false;
      this.oLevel.oBoardCreator = new ScissorsClasses.BoardCreator(this,this.oLevel.nBoardW,this.oLevel.nBoardH,this.oLevel.nGridSize);
      this.oLevel.createLevel(0);
      this.oTimer.startTimer(300);
      this.root.attachMovie("Qix","Qix",this.nQixDepth,{_x:this.X0,_y:this.Y0,rApp:this});
      this.oEnemyWalker.init();
   }
   function onStartPlayBtn(Void)
   {
      this.root.messageBoardMc._visible = false;
      this.blnGameOver = false;
      this.oLevel.createLevel();
      this.root.attachMovie("Qix","Qix",this.nQixDepth,{_x:this.X0,_y:this.Y0,rApp:this});
      this.oEnemyWalker.init();
      this.root.smbAnswer._visible = false;
      this.root.smbAnswer.onRelease = UtilsClasses.DelegateX.create(this,this.onSubmitRelease);
   }
   function stopGame(Void)
   {
   }
   function gameOver(str, nextB)
   {
      this.blnGameOver = true;
      this.root.Answer.tf.text = "";
      this.root.smbAnswer._visible = false;
      this.oLevel.oBoardCreator.mDrawPath.clear();
      this.oLevel.oBoardCreator.mDrawPathLine.clear();
      this.root.Qix.PathBD.dispose();
      this.root.Qix.removeMovieClip();
      var _loc2_ = 0;
      while(_loc2_ < this.oBonus.BonusArray.length)
      {
         this.oBonus.mBonus[this.oBonus.BonusArray[_loc2_]].removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
      this.oEnemyWalker.stopAllEnemies();
      Key.removeListener(this.oLevel.Listener);
      this.oTimer.stopTimer();
      var _loc3_;
      if(nextB)
      {
         this.root.roundOverSound.start();
         this.root.attachMovie("GameOver","GameOver",30000);
         this.root.GameOver.nextButton.onRelease = UtilsClasses.DelegateX.create(this,this.onNextBtnRelease);
         _loc3_ = this.root._parent.getMessage("mg_sc2",[""]);
         this.root.GameOver.gameOverMes.text = !(_loc3_ != undefined && _loc3_ != "") ? "ROUND OVER" : _loc3_;
      }
      else
      {
         this.root.gameOverSound.start();
         this.oLevel.oBoardCreator.BoardBD.dispose();
         this.oLevel.oBoardCreator.bmCuttingPiece.dispose();
         this.oLevel.oBoardCreator.bmPaper.dispose();
         delete this.oLevel.oBoardCreator.getGridRef();
         this.root.Qix.PathBD.dispose();
         this.root._parent.gameOver(this.nScore);
      }
   }
   function onGameOverBtnRelease()
   {
   }
   function setTypeMode()
   {
      this.bTypeMode = true;
      var focusObj = eval(Selection.getFocus());
      if(focusObj._parent._parent != this.root.Answer)
      {
         Selection.setFocus(this.root.Answer.letter0.txt);
         this.root.Answer.uLetter0.gotoAndPlay(2);
      }
      this.root.Answer.tf.text = "";
   }
   function setPause($bPause)
   {
      if($bPause)
      {
         this.oEnemyWalker.stopAllEnemies();
         this.bPause = true;
         this.root.Qix.setActive(false);
         this.oTimer.stopTimer();
      }
      else
      {
         this.bPause = false;
         this.oEnemyWalker.startAllEnemies();
         this.root.Qix.setActive(true);
         this.oTimer.startTimer(this.oTimer.getTime());
      }
   }
   function onSubmitRelease()
   {
      var _loc3_;
      _loc3_ = "";
      this.bTypeMode = false;
      this.setPause(false);
      var _loc2_ = 0;
      while(_loc2_ < this.oLevel.sAnswer.length)
      {
         this.root.Answer["uLetter" + _loc2_].gotoAndStop(1);
         if(this.root.Answer["letter" + _loc2_].txt.text == "")
         {
            _loc3_ += "_";
         }
         else
         {
            _loc3_ += this.root.Answer["letter" + _loc2_].txt.text;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(_loc3_.toLowerCase() == this.oLevel.sAnswer.toLowerCase())
      {
         this.roundOver();
         this.oLevel.oBoardCreator.OpenAll();
         this.root.Answer.tf.textColor = 3381504;
         this.root.Answer.tf.text = "Well done! that\'s the correct answer.";
      }
      else
      {
         this.root.Answer.tf.textColor = 16711680;
         this.root.Answer.tf.text = "Sorry, wrong answer.";
         this.oLevel.resetAnswer();
      }
   }
   function roundOver(Void)
   {
      this.oTimer.stopTimer();
      this.oLevel.setLevel(this.oLevel.getLevel() + 1);
      if(this.oLevel.getLevel() > 9)
      {
         this.gameOver("GAME OVER",false);
      }
      else
      {
         this.gameOver("ROUND OVER",true);
      }
   }
   function removeLife(Void)
   {
      this.nLives = this.nLives - 1;
      var _loc2_ = this.nLives;
      while(_loc2_ <= 3)
      {
         this.root.orange["life" + _loc2_]._visible = false;
         _loc2_ = _loc2_ + 1;
      }
      if(this.nLives <= 0)
      {
         this.gameOver("Game over",false);
      }
   }
   function countPercent(openPer, closePer)
   {
      var _loc3_;
      var _loc4_;
      _loc4_ = Math.round(closePer * 100 / this.nAllGrid);
      _loc3_ = 100 - _loc4_;
      this.root.orange.percentTF.text = _loc3_ + "/" + this.oLevel.arrPercent[this.oLevel.getLevel()] + "%";
      var _loc2_ = Math.round(openPer * 100 / this.nAllGrid);
      var _loc5_ = Math.round(_loc2_ * _loc2_ / 6) + (this.oLevel.getLevel() + 1) * _loc2_;
      this.setScore(_loc5_);
      if(this.oBonus.lastBonusTime < getTimer() - 5000)
      {
         this.oBonus.lastBonusTime = getTimer();
         this.oBonus.createPickUpBonus();
      }
      if(_loc3_ >= this.oLevel.nPercent)
      {
         this.oLevel.oBoardCreator.OpenAll();
         this.roundOver();
      }
   }
   function setScore(addToScore)
   {
      this.nScore += addToScore;
      this.root.orange.scoreTF.text = this.nScore;
   }
   function onNextBtnRelease()
   {
      this.root.GameOver.removeMovieClip();
      this.blnGameOver = false;
      this.oLevel.setLevel(this.oLevel.getLevel());
      this.root.messageBoardMc.gotoAndStop(1);
      this.root.messageBoardMc._visible = true;
      var _loc2_ = this.root._parent.getMessage("mg_sc1",[this.oLevel.arrPercent[this.oLevel.getLevel()]]);
      this.root.messageBoardMc.infoText.text = !(_loc2_ != undefined && _loc2_ != "") ? "reveal " + this.oLevel.arrPercent[this.oLevel.getLevel()] + "% to complete the round" : _loc2_.toLowerCase();
      _loc2_ = this.root._parent.getMessage("mg_rr1",[this.oLevel.getLevel() + 1]);
      this.root.messageBoardMc.titleText.text = !(_loc2_ != undefined && _loc2_ != "") ? "ROUND " + (this.oLevel.getLevel() + 1) : _loc2_;
   }
   function allLoaded(Void)
   {
      this.oLevel.oBoardCreator = new ScissorsClasses.BoardCreator(this,this.oLevel.nBoardW,this.oLevel.nBoardH,this.oLevel.nGridSize);
   }
   function onHelpBtnRelease()
   {
      this.root._parent.showHelp();
   }
}
