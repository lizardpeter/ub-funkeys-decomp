class wallball.Main extends arkadium.Main
{
   static var _cInstance = null;
   function Main()
   {
      super();
   }
   static function getInstance()
   {
      if(!wallball.Main._cInstance)
      {
         wallball.Main._cInstance = new wallball.Main();
      }
      return wallball.Main._cInstance;
   }
   function onInitialize(mcStage)
   {
      trace("INTI");
      super.onInitialize(mcStage, true);
      mcStage._smcGUIManager.onInitialize();
      mcStage.gamePause = function(bPause)
      {
         arkadium.EventManager.getInstance().broadcastMessage(bPause ? "PAUSE_GAME" : "UNPAUSE_GAME");
      };
      this._cSoundManager = new arkadium.SoundManager();
      this._cSoundManager.onInitialize(mcStage);
      this._cSoundManager.attachSoundInLibrary("Bonus_1", false, 100);
      this._cSoundManager.attachSoundInLibrary("Bonus_2", false, 100);
      this._cSoundManager.attachSoundInLibrary("Bonus_3", false, 100);
      this._cSoundManager.attachSoundInLibrary("Bonus_4", false, 100);
      this._cSoundManager.attachSoundInLibrary("Bonus_5", false, 100);
      this._cSoundManager.attachSoundInLibrary("Cookie_Catch", false, 100);
      this._cSoundManager.attachSoundInLibrary("Flip_1", false, 100);
      this._cSoundManager.attachSoundInLibrary("Flip_2", false, 100);
      this._cSoundManager.attachSoundInLibrary("Footsteps_1", false, 100);
      this._cSoundManager.attachSoundInLibrary("Footsteps_2", false, 100);
      this._cSoundManager.attachSoundInLibrary("Hit_Wall_1", false, 100);
      this._cSoundManager.attachSoundInLibrary("Hit_Wall_2", false, 100);
      this._cSoundManager.attachSoundInLibrary("Hit_Wall_3", false, 100);
      this._cSoundManager.attachSoundInLibrary("Score", false, 100);
      this._cSoundManager.attachSoundInLibrary("Throw", false, 80);
      mcStage.globalSound = new Sound(mcStage);
   }
   function muteSound(bMute)
   {
      this._cSoundManager.muteSound(bMute);
   }
   function parentGameStart()
   {
      this._mcStage._parent.gameStart();
   }
   function parentGameOver(nScore)
   {
      this.muteSound(true);
      this._mcStage._parent.gameOver(nScore);
   }
   function parentShowHelp()
   {
      this._mcStage._parent.showHelp();
   }
}
