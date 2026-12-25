class airhockey.OptionsPanel extends arkadium.GUIPanel
{
   var _smcAutoRound;
   var _smcPlayAmbient;
   var _smcPlayCutViews;
   var _smcPlaySoundEffects;
   var _smcShowHelp;
   function OptionsPanel()
   {
      super.registerPanel(this,"OPTIONS_PANEL");
   }
   function onInitialize()
   {
   }
   function onResume()
   {
      airhockey.EventBroadcaster.getInstance().broadcastMessage("RESUME_GAME");
      super.showMe(false);
   }
   function onKeyDown()
   {
      if(Key.getCode() == 83)
      {
         this.playAmbient();
      }
      if(Key.getCode() == 69)
      {
         this.playSoundEffects();
      }
      if(Key.getCode() == 65)
      {
         this.playCutViews();
      }
   }
   function playAmbient()
   {
      airhockey.SoundController.getInstance().playRadioButton();
      var _loc2_ = this._smcPlayAmbient._currentframe == 1;
      this._smcPlayAmbient.gotoAndStop(!_loc2_ ? "On" : "Off");
      airhockey.SoundController.getInstance().turnAmbientOn(!_loc2_);
      airhockey.GlobalDataManager.getInstance().setAmbientOption(!_loc2_);
   }
   function playSoundEffects()
   {
      airhockey.SoundController.getInstance().playRadioButton();
      var _loc2_ = this._smcPlaySoundEffects._currentframe == 1;
      this._smcPlaySoundEffects.gotoAndStop(!_loc2_ ? "On" : "Off");
      airhockey.SoundController.getInstance().turnSoundOn(true);
      airhockey.GlobalDataManager.getInstance().setSoundOption(!_loc2_);
   }
   function playCutViews()
   {
      airhockey.SoundController.getInstance().playRadioButton();
      var _loc2_ = this._smcPlayCutViews._currentframe == 1;
      this._smcPlayCutViews.gotoAndStop(!_loc2_ ? "On" : "Off");
      airhockey.GlobalDataManager.getInstance().setAnimOption(!_loc2_);
   }
   function automateRounds()
   {
      airhockey.SoundController.getInstance().playRadioButton();
      var _loc2_ = this._smcAutoRound._currentframe == 1;
      this._smcAutoRound.gotoAndStop(!_loc2_ ? "On" : "Off");
      airhockey.GlobalDataManager.getInstance().setContOption(!_loc2_);
   }
   function showHelp()
   {
      airhockey.SoundController.getInstance().playRadioButton();
      if(this._smcShowHelp._currentframe == 1)
      {
         this._smcShowHelp.gotoAndStop("Off");
         airhockey.GlobalDataManager.getInstance().setHelpOption(false);
      }
      else
      {
         this._smcShowHelp.gotoAndStop("On");
         airhockey.GlobalDataManager.getInstance().setHelpOption(true);
      }
   }
   function showPanel()
   {
      this._smcShowHelp.gotoAndStop(!airhockey.GlobalDataManager.getInstance()._bHelpOn ? "Off" : "On");
   }
}
