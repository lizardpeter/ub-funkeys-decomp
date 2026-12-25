class airhockey.HelpPanel extends arkadium.GUIPanel
{
   var _parent;
   var _sbtPlay;
   var _smcShowWindow;
   function HelpPanel()
   {
      super.registerPanel(this,"HELP_PANEL");
   }
   function onInitialize()
   {
      this._smcShowWindow.gotoAndStop("Off");
      this._smcShowWindow.onPress = function()
      {
         this._parent.showWindow();
      };
      this._sbtPlay.onPress = function()
      {
         this._parent.onResume();
      };
   }
   function onResume()
   {
      airhockey.EventBroadcaster.getInstance().broadcastMessage("RESUME_GAME");
      super.showMe(false);
   }
   function showWindow()
   {
      if(this._smcShowWindow._currentframe == 1)
      {
         this._smcShowWindow.gotoAndStop("Off");
         airhockey.GlobalDataManager.getInstance().setHelpOption(false);
      }
      else
      {
         this._smcShowWindow.gotoAndStop("On");
         airhockey.GlobalDataManager.getInstance().setHelpOption(true);
      }
   }
   function showPanel()
   {
      this._smcShowWindow.gotoAndStop(!airhockey.GlobalDataManager.getInstance()._bHelpOn ? "Off" : "On");
   }
}
