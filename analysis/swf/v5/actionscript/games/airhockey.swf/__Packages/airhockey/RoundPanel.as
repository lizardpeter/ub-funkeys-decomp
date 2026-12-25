class airhockey.RoundPanel extends arkadium.GUIPanel
{
   var _aAnimationList;
   var _bComputerWon;
   var _bGameOver;
   var _bScoreShown;
   var _nContinueINT;
   var _parent;
   var _sRadicaText;
   var _sbtBoo;
   var _smcAnimations;
   var _smcMallet;
   var _smcRadicaAnimation;
   var gotoAndStop;
   var nGoal;
   var stop;
   function RoundPanel()
   {
      super.registerPanel(this,"ROUND_PANEL");
      this.nGoal = 7;
      this._aAnimationList = new Array();
   }
   function onInitialize()
   {
      this.stop();
      this._smcAnimations.stop();
      this._sbtBoo.onPress = function()
      {
         airhockey.SoundController.getInstance().playBoo();
      };
      this._smcAnimations._sbtContinue.onPress = function()
      {
         this._parent._parent.onContinue();
      };
   }
   function showPanel(oParams)
   {
      this.gotoAndStop(airhockey.GlobalDataManager.getInstance()._nCurrentTable + 1);
      this._smcMallet.gotoAndStop(airhockey.GlobalDataManager.getInstance()._nComputerMallet + 1);
      this._smcAnimations._sbtContinue._visible = airhockey.GlobalDataManager.getInstance()._bShowContinue;
      this._bScoreShown = false;
      this._bGameOver = false;
      this._bComputerWon = false;
      this.determineGameState();
      this.onContinue();
   }
   function determineGameState()
   {
      var _loc2_ = airhockey.GlobalDataManager.getInstance()._nP1Score;
      var _loc3_ = airhockey.GlobalDataManager.getInstance()._nP2Score;
      if(airhockey.GlobalDataManager.getInstance()._nLeadPoints == 7)
      {
         if(_loc2_ == this.nGoal)
         {
            airhockey.SoundController.getInstance().playYouWin();
         }
         else
         {
            airhockey.SoundController.getInstance().playYouLose();
         }
         this._sRadicaText = "Shut out!";
         this._bGameOver = true;
         return undefined;
      }
      if(airhockey.GlobalDataManager.getInstance()._bTimeLeft)
      {
         if(_loc2_ == this.nGoal)
         {
            airhockey.SoundController.getInstance().playYouWin();
            this._sRadicaText = "You win!";
            this._bGameOver = true;
            return undefined;
         }
         if(_loc3_ == this.nGoal)
         {
            airhockey.SoundController.getInstance().playYouLose();
            this._sRadicaText = "You lose!";
            this._bGameOver = true;
            this._bComputerWon = true;
            return undefined;
         }
      }
      else
      {
         if(_loc2_ > _loc3_)
         {
            airhockey.SoundController.getInstance().playYouWin();
            this._sRadicaText = "You win!";
            this._bGameOver = true;
            return undefined;
         }
         if(_loc2_ < _loc3_)
         {
            airhockey.SoundController.getInstance().playYouLose();
            this._sRadicaText = "You lose!";
            this._bGameOver = true;
            this._bComputerWon = true;
            return undefined;
         }
         if(_loc2_ == _loc3_)
         {
            this._sRadicaText = "Double puck overtime";
            airhockey.GlobalDataManager.getInstance()._bSuddenDeath = true;
            return undefined;
         }
      }
      if(airhockey.GlobalDataManager.getInstance()._bSelfScored)
      {
         if(Math.round(Math.random()))
         {
            airhockey.SoundController.getInstance().playTableGoal();
            this._sRadicaText = "You scored on yourself!";
            return undefined;
         }
      }
      if(airhockey.GlobalDataManager.getInstance()._nLeadPoints == 6)
      {
         airhockey.SoundController.getInstance().playTableGoal();
         this._sRadicaText = "Six in a row!";
         return undefined;
      }
      if(airhockey.GlobalDataManager.getInstance()._nLeadPoints == 5)
      {
         airhockey.SoundController.getInstance().playTableGoal();
         this._sRadicaText = "Five in a row!";
         return undefined;
      }
      if(airhockey.GlobalDataManager.getInstance()._nLeadPoints == 4)
      {
         airhockey.SoundController.getInstance().playTableGoal();
         this._sRadicaText = "Four in a row!";
         return undefined;
      }
      if(airhockey.GlobalDataManager.getInstance()._nLeadPoints == 3)
      {
         airhockey.SoundController.getInstance().playTableGoal();
         this._sRadicaText = "Three in a row!";
         return undefined;
      }
      if(airhockey.GlobalDataManager.getInstance()._nLeadPoints == 2)
      {
         airhockey.SoundController.getInstance().playTableGoal();
         this._sRadicaText = "Two in a row!";
         return undefined;
      }
      if(_loc2_ == _loc3_)
      {
         airhockey.SoundController.getInstance().playTableGoal();
         this._sRadicaText = "Score!";
         return undefined;
      }
      if(Math.random() < 0.75)
      {
         airhockey.SoundController.getInstance().playTableGoal();
         this._sRadicaText = "Score!";
      }
      else
      {
         airhockey.SoundController.getInstance().playTableGoal();
         this._sRadicaText = "Score!";
      }
   }
   function processCutView(sAnimationName, sSoundName)
   {
      var _loc2_;
      if(airhockey.GlobalDataManager.getInstance()._bShowAnims)
      {
         trace(sAnimationName);
         _loc2_ = new Object();
         _loc2_.sAnimationName = sAnimationName;
         _loc2_.sSoundName = sSoundName;
         this._aAnimationList.push(_loc2_);
      }
   }
   function showAnimation()
   {
      var _loc2_ = this._aAnimationList.shift();
      airhockey.SoundController.getInstance().playSoundName(_loc2_.sSoundName);
      this._smcAnimations.gotoAndStop(_loc2_.sAnimationName);
   }
   function showScoreStats()
   {
      airhockey.SoundController.getInstance().stopSliding();
      var _loc2_ = !airhockey.GlobalDataManager.getInstance()._bPlayerScored ? "Green" : "Red";
      this._smcRadicaAnimation.gotoAndPlay(_loc2_);
      this._smcRadicaAnimation.textAnimation.textField.text = this._sRadicaText;
      this._bScoreShown = true;
   }
   function hideThisPanel()
   {
      super.showMe(false);
   }
   function onContinue()
   {
      clearInterval(this._nContinueINT);
      if(this._bScoreShown)
      {
         if(this._bGameOver)
         {
            airhockey.GlobalDataManager.getInstance().calculateScore(this._bComputerWon);
            if(airhockey.GlobalDataManager.getInstance()._bPracticeMode || this._bComputerWon)
            {
               airhockey.EventBroadcaster.getInstance().broadcastMessage("END_GAME");
            }
            else
            {
               airhockey.EventBroadcaster.getInstance().broadcastMessage("SHOW_TOURNAMENT");
            }
         }
         else
         {
            airhockey.EventBroadcaster.getInstance().broadcastMessage("NEXT_ROUND");
         }
         super.showMe(false);
      }
      else
      {
         this.showScoreStats();
         if(!this._smcAnimations._sbtContinue._visible)
         {
            this._nContinueINT = setInterval(this,"onContinue",2000);
         }
      }
   }
}
