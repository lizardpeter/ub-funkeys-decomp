class airhockey.IntroPanel extends arkadium.GUIPanel
{
   var _currentframe;
   var _parent;
   var _sbtPlay;
   var _totalframes;
   var gotoAndPlay;
   var gotoAndStop;
   var onEnterFrame;
   function IntroPanel()
   {
      super.registerPanel(this,"INTRO_PANEL");
   }
   function onInitialize()
   {
      super.showMe(false);
      airhockey.GlobalDataManager.getInstance()._bPracticeMode = true;
      airhockey.GlobalDataManager.getInstance()._sPlayer1Name = "Guest";
      airhockey.GlobalDataManager.getInstance()._nCurrentTable = 0;
      airhockey.GlobalDataManager.getInstance()._nCurrentMallet = 0;
      airhockey.GlobalDataManager.getInstance()._nMaxTables = 0;
      airhockey.GlobalDataManager.getInstance()._nMaxMallets = 1;
      this.playGame();
   }
   function showIntro()
   {
      super.showMe(true);
      this.gotoAndPlay(1);
      this._sbtPlay.gotoAndStop(1);
      this.onEnterFrame = this.monitorAnimation;
   }
   function monitorAnimation()
   {
      if(this._currentframe == 40)
      {
         delete this.onEnterFrame;
         this._sbtPlay.gotoAndStop(1);
         this._sbtPlay.onPress = function()
         {
            this.gotoAndStop(3);
         };
         this._sbtPlay.onRelease = function()
         {
            this._parent.viewOptions();
         };
      }
      if(this._currentframe == this._totalframes)
      {
         delete this.onEnterFrame;
         airhockey.GlobalDataManager.getInstance().resetFinalScore();
         airhockey.GlobalDataManager.getInstance()._nCurrentRound = 1;
         airhockey.EventBroadcaster.getInstance().broadcastMessage("NEW_GAME");
         super.showMe(false);
      }
   }
   function viewOptions()
   {
      airhockey.SoundController.getInstance().playCoinSlot();
      this.onEnterFrame = this.monitorAnimation;
      this.gotoAndPlay(41);
   }
   function playGame()
   {
      this.onEnterFrame = this.monitorAnimation;
      this.gotoAndPlay(76);
   }
}
