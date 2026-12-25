class mummy_3d_match.game.GameView extends mummy_3d_match.common.GUIPanel
{
   var _fnDelegateFunction;
   var _parent;
   var _sbtEndGame;
   var _sbtHelp;
   var _sbtPause;
   var _smcBoard;
   var _smcMusicBtn;
   var _smcSoundBtn;
   var _stxScore;
   function GameView()
   {
      super.registerPanel(this,"GAME_VIEW");
      this._sbtEndGame.onPress = function()
      {
         this._parent.endGame();
      };
      this._sbtEndGame.onRollOver = function()
      {
         mummy_3d_match.game.Main.getInstance()._cSoundManager.rolloverSoundStart();
      };
      this._sbtHelp.onRelease = function()
      {
         this._parent.showHelp();
      };
      this._sbtHelp.onRollOver = function()
      {
         mummy_3d_match.game.Main.getInstance()._cSoundManager.rolloverSoundStart();
      };
      this._sbtPause.onRelease = function()
      {
         this._parent.pauseGame();
      };
      this._sbtPause.onRollOver = function()
      {
         mummy_3d_match.game.Main.getInstance()._cSoundManager.rolloverSoundStart();
      };
   }
   function onInitialize()
   {
      mummy_3d_match.game.Main.getInstance()._cEventManager.addEventListener("START_GAME",mx.utils.Delegate.create(this,this.startGame));
      this._smcMusicBtn.onInitialize(mummy_3d_match.game.Main.getInstance()._cSoundManager);
      this._smcSoundBtn.onInitialize(mummy_3d_match.game.Main.getInstance()._cSoundManager);
      this._smcBoard.onInitialize();
   }
   function startGame()
   {
      this._fnDelegateFunction = mx.utils.Delegate.create(this,this.onEndLoaded);
      mummy_3d_match.game.Main.getInstance()._cEventManager.addEventListener("END_LOADED",this._fnDelegateFunction);
      super.showMe(true);
      mummy_3d_match.game.DataManager.getInstance().initVars();
      this.startNewLevel();
   }
   function pauseGame()
   {
      mummy_3d_match.game.DataManager.getInstance().pauseGame();
   }
   function startNewLevel()
   {
      mummy_3d_match.game.DataManager.getInstance().loadNewLevel();
      this.displayScore();
   }
   function displayScore()
   {
      this._stxScore.text = String(mummy_3d_match.game.DataManager.getInstance().getScore());
   }
   function endGame()
   {
      mummy_3d_match.game.Main.getInstance()._cEventManager.broadcastMessage("END_GAME");
   }
   function onEndLoaded()
   {
      super.showMe(false);
      mummy_3d_match.game.Main.getInstance()._cEventManager.removeEventListener("END_LOADED",this._fnDelegateFunction);
   }
   function showHelp()
   {
      mummy_3d_match.game.Main.getInstance()._smcMyStage._parent.showHelp();
   }
}
