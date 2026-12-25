class whackmouse.IntroPanel extends _arkadium_eek.GUIPanel
{
   var _bLevelsLoaded;
   var _parent;
   var intro_help_mc;
   var play;
   function IntroPanel()
   {
      super.registerPanel(this,"INTRO_PANEL");
   }
   function onInitialize()
   {
      whackmouse.EventBroadcaster.getInstance().addEventListener("SHOW_INTRO",mx.utils.Delegate.create(this,this.showMe));
      whackmouse.EventBroadcaster.getInstance().addEventListener("LEVELS_LOADED",mx.utils.Delegate.create(this,this.levelsLoaded));
      this._bLevelsLoaded = false;
      this.showMe();
   }
   function levelsLoaded(oEvent)
   {
      this._bLevelsLoaded = true;
      whackmouse.SoundController.getInstance().playIntroPart(0);
      this.play();
   }
   function showMe(oEvent)
   {
      whackmouse.SoundController.getInstance().playIntroPart(0);
      this.intro_help_mc.ok_btn.onRelease = function()
      {
         this._parent._parent.playGame();
         whackmouse.SoundController.getInstance().playButtonClick();
      };
      this.intro_help_mc.ok_btn.onRollOver = function()
      {
         whackmouse.SoundController.getInstance().playButtonRollOver();
      };
      if(this._parent._parent.oParams.is_first == 1)
      {
         super.showMe(true);
         this.intro_help_mc.help_txt = this._parent._parent.oParams.data.help;
      }
      else
      {
         this.playGame();
      }
   }
   function playGame()
   {
      trace("intro panel NEW GAME");
      whackmouse.EventBroadcaster.getInstance().broadcastMessage("NEW_GAME");
      whackmouse.SoundController.getInstance().playThemeMusic();
      super.showMe(false);
   }
}
