class game.IntroPanel extends arkadium.GUIPanel
{
   var _sbtStart;
   function IntroPanel()
   {
      super.registerPanel(this,"INTRO_PANEL");
      this._sbtStart.onRelease = mx.utils.Delegate.create(this,this.startGame);
      this._sbtStart.onRollOver = function()
      {
         game.Main.getInstance()._cSoundManager.rolloverSoundStart();
      };
   }
   function onInitialize()
   {
      var _loc2_ = new arkadium.Utility();
      this.startGame();
   }
   function startGame()
   {
      game.Main.getInstance()._cEventManager.broadcastMessage("START_GAME");
      super.showMe(false);
   }
}
