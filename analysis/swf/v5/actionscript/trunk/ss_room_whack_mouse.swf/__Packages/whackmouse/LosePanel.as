class whackmouse.LosePanel extends _arkadium_eek.GUIPanel
{
   var _parent;
   var _sbtContinue;
   var _stxAccuracy;
   var _stxBonus;
   var _stxMiceHit;
   var _stxMiceMissed;
   var _stxScore;
   var idInterval;
   var mcGameOver;
   function LosePanel()
   {
      super.registerPanel(this,"LOSE_PANEL");
   }
   function onInitialize()
   {
      trace("lose panel onInitialize");
      whackmouse.EventBroadcaster.getInstance().addEventListener("SHOW_LOSE",mx.utils.Delegate.create(this,this.showMe));
      this._sbtContinue.onRelease = function()
      {
         this._parent.continueGame();
         whackmouse.SoundController.getInstance().playButtonClick();
      };
      this._sbtContinue.onRollOver = function()
      {
         whackmouse.SoundController.getInstance().playButtonRollOver();
      };
   }
   function showMe(oEvent)
   {
      this._stxMiceHit.text = whackmouse.DataManager.getInstance().getMiceHit().toString();
      this._stxMiceMissed.text = whackmouse.DataManager.getInstance().getMiceMissed().toString();
      this._stxAccuracy.text = whackmouse.DataManager.getInstance().getAccuracy().toString();
      this._stxBonus.text = whackmouse.DataManager.getInstance().getScore().toString();
      this._stxScore.text = whackmouse.DataManager.getInstance().getScore(true).toString();
      this.mcGameOver.mcGameOver.gotoAndPlay(1);
      super.showMe(true);
      this.idInterval = setInterval(this,"continueGame",3000);
   }
   function continueGame()
   {
      clearInterval(this.idInterval);
      whackmouse.EventBroadcaster.getInstance().broadcastMessage("SHOW_END_PANEL");
      this._parent.mc_gameP.onExitRelease();
      super.showMe(false);
   }
}
