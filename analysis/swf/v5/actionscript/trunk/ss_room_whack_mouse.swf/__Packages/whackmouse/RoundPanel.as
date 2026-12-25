class whackmouse.RoundPanel extends _arkadium_eek.GUIPanel
{
   var _parent;
   var _sbtContinue;
   var _stxAccuracy;
   var _stxMiceHit;
   var _stxMiceMissed;
   var _stxScore;
   var idInterval;
   var mcGoodJob;
   var mcNextRound;
   function RoundPanel()
   {
      super.registerPanel(this,"ROUND_PANEL");
   }
   function onInitialize()
   {
      trace("round panel onInittialize");
      this._sbtContinue.onRelease = function()
      {
         this._parent.continueGame();
         whackmouse.SoundController.getInstance().playButtonClick();
      };
      this._sbtContinue.onRollOver = function()
      {
         whackmouse.SoundController.getInstance().playButtonRollOver();
      };
      whackmouse.EventBroadcaster.getInstance().addEventListener("SHOW_ROUND",mx.utils.Delegate.create(this,this.showMe));
   }
   function showMe(oEvent)
   {
      trace("roundPanel showMe");
      this._stxMiceHit.text = whackmouse.DataManager.getInstance().getMiceHit().toString();
      this._stxMiceMissed.text = whackmouse.DataManager.getInstance().getMiceMissed().toString();
      this._stxAccuracy.text = whackmouse.DataManager.getInstance().getAccuracy().toString();
      this._stxScore.text = whackmouse.DataManager.getInstance().getScore().toString();
      this.mcGoodJob.gotoAndPlay(1);
      this.mcNextRound.mcNextRound.gotoAndPlay(1);
      super.showMe(true);
      this.idInterval = setInterval(this,"continueGame",3000);
   }
   function continueGame()
   {
      clearInterval(this.idInterval);
      whackmouse.SoundController.getInstance().playThemeMusic();
      whackmouse.EventBroadcaster.getInstance().broadcastMessage("NEW_ROUND");
      super.showMe(false);
   }
}
