class game.HelpView extends MovieClip
{
   var _mcBtnHelp;
   var _mcOptions;
   function HelpView()
   {
      super();
      this._mcBtnHelp._btnShowHelp.onRelease = mx.utils.Delegate.create(this,this.showHelp);
   }
   function initOnStart()
   {
   }
   function onInitialize()
   {
   }
   function initMcShowOnStart()
   {
   }
   function pressOnStartBtn()
   {
   }
   function showOnStart()
   {
   }
   function onStartOn()
   {
   }
   function onStartOff()
   {
   }
   function showHelp()
   {
      var _loc1_ = game.MainRadica.getInstance()._smcMyStage;
      _loc1_._parent.showHelp();
      game.MainRadica.getInstance()._cSoundManager._sndOptionButtonPressStart();
   }
   function closeHelp()
   {
      this.gotoAndPlay("close");
      this._mcBtnHelp.gotoAndPlay("close");
      this._mcOptions.gotoAndPlay("close");
      game.MainRadica.getInstance()._cSoundManager._sndOptionButtonPressStart();
   }
}
