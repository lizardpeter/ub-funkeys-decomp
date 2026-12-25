class game.GameView extends arkadium.GUIPanel
{
   var _fnDelegateFunction;
   var _parent;
   var _sbtEndGame;
   var _smcBoard;
   var _stxScore;
   function GameView()
   {
      super.registerPanel(this,"GAME_VIEW");
      this._sbtEndGame.onRelease = function()
      {
         this._parent.endGame();
      };
      this._sbtEndGame.onRollOver = function()
      {
         game.Main.getInstance()._cSoundManager.rolloverSoundStart();
      };
   }
   function onInitialize()
   {
      game.Main.getInstance()._cEventManager.addEventListener("START_GAME",mx.utils.Delegate.create(this,this.startGame));
      game.Main.getInstance()._cEventManager.addEventListener("RESTART_GAME",mx.utils.Delegate.create(this,this.restartGame));
      this._smcBoard.onInitialize();
   }
   function startGame()
   {
      this._fnDelegateFunction = mx.utils.Delegate.create(this,this.onEndLoaded);
      game.Main.getInstance()._cEventManager.addEventListener("END_LOADED",this._fnDelegateFunction);
      super.showMe(true);
      this._smcBoard.onReset();
   }
   function restartGame()
   {
      super.showMe(true);
      this._smcBoard.onReset();
   }
   function setScore(nScore)
   {
      this._stxScore.text = nScore.toString();
      game.DataManager.getInstance().setScore(nScore);
   }
   function endGame()
   {
      game.Main.getInstance()._cEventManager.broadcastMessage("END_GAME");
      trace("endGame");
   }
   function onEndLoaded()
   {
      super.showMe(false);
      game.Main.getInstance()._cEventManager.removeEventListener("END_LOADED",this._fnDelegateFunction);
   }
}
