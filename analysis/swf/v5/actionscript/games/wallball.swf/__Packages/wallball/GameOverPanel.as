class wallball.GameOverPanel extends arkadium.GUIPanel
{
   var _sbtNo;
   var _sbtYes;
   var _stxStatus;
   function GameOverPanel()
   {
      super.registerPanel(this,"GAMEOVER_PANEL");
      this._sbtYes.onPress = mx.utils.Delegate.create(this,this.playAgain);
      this._sbtNo.onPress = mx.utils.Delegate.create(this,this.endGame);
   }
   function onInitialize()
   {
      arkadium.EventManager.getInstance().addEventListener("SHOW_GAMEOVER",mx.utils.Delegate.create(this,this.showGameOver));
   }
   function showGameOver(oEvent)
   {
      this._stxStatus.text = oEvent.target;
      super.showMe(true);
   }
   function endGame()
   {
   }
   function playAgain()
   {
      arkadium.EventManager.getInstance().broadcastMessage("START_GAME");
      super.showMe(false);
   }
}
