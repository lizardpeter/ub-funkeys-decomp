class whackmouse.HelpPanel extends _arkadium_eek.GUIPanel
{
   var _parent;
   var help_txt;
   var ok_btn;
   function HelpPanel()
   {
      super.registerPanel(this,"HELP_PANEL");
   }
   function onInitialize()
   {
      whackmouse.EventBroadcaster.getInstance().addEventListener("SHOW_HELP",mx.utils.Delegate.create(this,this.showMe));
      this.ok_btn.onRelease = function()
      {
         this._parent.continueGame();
         whackmouse.SoundController.getInstance().playButtonClick();
      };
      this.ok_btn.onRollOver = function()
      {
         whackmouse.SoundController.getInstance().playButtonRollOver();
      };
   }
   function showMe(oEvent)
   {
      super.showMe(true);
      this.help_txt = this._parent._parent.oParams.data.help;
   }
   function continueGame()
   {
      whackmouse.EventBroadcaster.getInstance().broadcastMessage("RESUME_FROM_HELP");
      super.showMe(false);
   }
}
