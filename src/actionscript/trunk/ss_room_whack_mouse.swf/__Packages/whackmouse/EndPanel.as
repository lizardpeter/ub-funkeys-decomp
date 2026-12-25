class whackmouse.EndPanel extends _arkadium_eek.GUIPanel
{
   function EndPanel()
   {
      super.registerPanel(this, "END_PANEL");
      this._smcErrorDelay.stop();
   }
   function onInitialize()
   {
      whackmouse.EventBroadcaster.getInstance().addEventListener("SHOW_END_PANEL", mx.utils.Delegate.create(this, this.endGame));
   }
   function endGame()
   {
      whackmouse.SoundController.getInstance().stopThemeMusic();
      var _loc1_ = whackmouse.DataManager.getInstance().getScore(true);
   }
}
