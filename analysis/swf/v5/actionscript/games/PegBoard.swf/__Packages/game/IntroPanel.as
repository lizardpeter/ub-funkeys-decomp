class game.IntroPanel extends arkadium.GUIPanelPegBoard
{
   var _mcIntro;
   var _smcScrim;
   function IntroPanel()
   {
      super.registerPanel(this,"INTRO_PANEL");
      this._smcScrim._sbtnScrim.useHandCursor = false;
      this._mcIntro._mcIntroAnimation._sbtStart.onRelease = mx.utils.Delegate.create(this,this.btnStartRelease);
      this._mcIntro._mcIntroAnimation._sbtStart.onRollOver = mx.utils.Delegate.create(this,this.btnStartRollOver);
      this._mcIntro._mcIntroAnimation._sbtStart.onRollOut = mx.utils.Delegate.create(this,this.btnStartRollOut);
   }
   function onInitialize()
   {
      super.showMe(true);
      this._smcScrim._sbtnScrim.useHandCursor = false;
      this.startGame();
   }
   function startGame()
   {
      game.MainRadica.getInstance()._cEventManager.broadcastMessage("START_GAME");
      super.showMe(false);
   }
   function btnStartRelease()
   {
      this._mcIntro.gotoAndPlay(2);
      game.MainRadica.getInstance()._cSoundManager._sndMainButtonPressStart();
      Key.removeListener(this);
   }
   function btnStartRollOver()
   {
      this._mcIntro._mcIntroAnimation._mcPlayBtnOver.gotoAndPlay(2);
      game.MainRadica.getInstance()._cSoundManager._sndMainButtonRollStart();
   }
   function btnStartRollOut()
   {
      this._mcIntro._mcIntroAnimation._mcPlayBtnOver.gotoAndPlay(13);
   }
   function onKeyDown()
   {
      if(Key.getCode() == 13)
      {
         this.btnStartRelease();
      }
   }
}
