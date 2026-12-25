class grid.IntroPanel extends arkadium.GUIPanel
{
   var _btnStart;
   var _sbtStart;
   var _sdtTitleText;
   var _smcMusicBtn;
   var _smcSoundBtn;
   var intro_mc;
   function IntroPanel()
   {
      if(!grid.Main.getInstance().toD)
      {
         this.intro_mc._x = -1;
         this.intro_mc._y = 0;
         this._btnStart._x = 280;
         this._btnStart._y = 380;
         this._btnStart.onRelease = mx.utils.Delegate.create(this,this.startGame);
         this._sbtStart._y += 500;
      }
      super.registerPanel(this,"INTRO_PANEL");
      this._sbtStart.onRollOver = function()
      {
         grid.Main.getInstance()._cSoundManager.rolloverSoundStart();
      };
   }
   function onInitialize()
   {
      var _loc3_ = new arkadium.Utility();
      super.showMe(true);
      this._smcMusicBtn.onInitialize(grid.Main.getInstance()._cSoundManager);
      this._smcSoundBtn.onInitialize(grid.Main.getInstance()._cSoundManager);
      this._sdtTitleText.text = "This is the main Title Screen That is resized based on the bounds of the text Field";
      _loc3_.resizeThisTextField(this._sdtTitleText,0,0,6);
      this.startGame();
   }
   function startGame()
   {
      grid.Main.getInstance()._cEventManager.broadcastMessage("START_GAME");
      super.showMe(false);
   }
}
