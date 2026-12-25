class ChineseCheckers.GameView extends arkadium.GUIPanel
{
   var _fnDelegateFunction;
   var _parent;
   var _sbtEndGame;
   var _sbtHelp;
   var _smcBoard;
   var _smcOpponentColor;
   var _smcPlayerColor;
   var _smcWaitingForOpponent;
   var _smcWhiteBorders;
   var _stxPlayerName0;
   var _stxPlayerName1;
   var _stxScore;
   var _stxTime0;
   var _stxTime1;
   var stop;
   var swapDepths;
   function GameView()
   {
      super.registerPanel(this,"GAME_VIEW");
      this._sbtEndGame.onRelease = function()
      {
         this._parent.endGame();
      };
      this._sbtEndGame.onRollOver = function()
      {
         ChineseCheckers.Main.getInstance()._cSoundManager.rolloverSoundStart();
      };
      this.stop();
      this._smcWhiteBorders._visible = false;
      this._smcWaitingForOpponent._visible = false;
      this._smcWaitingForOpponent.stop();
      this._sbtHelp.onRelease = function()
      {
         ChineseCheckers.Main.getInstance()._smcMyStage._parent.showHelp();
      };
   }
   function swapScrim()
   {
      this.swapDepths(this._parent._smcScrim);
   }
   function onInitialize()
   {
      super.showMe(false);
      ChineseCheckers.Main.getInstance()._cEventManager.addEventListener("START_GAME",mx.utils.Delegate.create(this,this.startGame));
      ChineseCheckers.Main.getInstance()._cEventManager.addEventListener("RESTART_GAME",mx.utils.Delegate.create(this,this.restartGame));
      this._stxTime0.text = "";
      this._stxTime1.text = "";
      this._smcPlayerColor._visible = false;
      this._smcOpponentColor._visible = false;
      this._smcBoard.onInitialize();
   }
   function startGame()
   {
      this._fnDelegateFunction = mx.utils.Delegate.create(this,this.onEndLoaded);
      ChineseCheckers.Main.getInstance()._cEventManager.addEventListener("END_LOADED",this._fnDelegateFunction);
      super.showMe(true);
      this._smcBoard.onReset();
   }
   function restartGame()
   {
      super.showMe(true);
      this._smcBoard.onReset();
   }
   function hideWaitingForOpponent()
   {
      this._smcWaitingForOpponent._visible = false;
      this._smcWaitingForOpponent.stop();
   }
   function showWaitingForOpponent()
   {
      this._smcWaitingForOpponent._visible = true;
      this._smcWaitingForOpponent.gotoAndPlay(1);
   }
   function setScore(nScore)
   {
      this._stxScore.text = nScore.toString();
      ChineseCheckers.DataManager.getInstance().setScore(nScore);
   }
   function endGame()
   {
      ChineseCheckers.Main.getInstance()._cEventManager.broadcastMessage("END_GAME");
      trace("endGame");
   }
   function setPlayerNames(name0, name1)
   {
      if(name0 == undefined)
      {
         name0 = "";
      }
      if(name1 == undefined)
      {
         name1 = "";
      }
      this._stxPlayerName0.text = name0;
      this._stxPlayerName1.text = name1;
      this.cutNames(this._stxPlayerName0);
      this.cutNames(this._stxPlayerName1);
   }
   function cutNames(tf)
   {
      var _loc3_;
      var _loc2_;
      if(tf.textWidth > tf._width - 10)
      {
         tf.text += "...";
         _loc3_ = tf.textWidth;
         _loc2_ = _loc3_;
         while(_loc2_ >= tf._width - 10)
         {
            if(tf.textWidth <= tf._width)
            {
               break;
            }
            tf.text = tf.text.substring(tf.text.length - 4,0) + "...";
            _loc2_ = _loc2_ - 1;
         }
      }
   }
   function setFunkeyHeads(id0, id1)
   {
      this._smcBoard._smcFunkeyHead0.gotoAndStop(id0);
      this._smcBoard._smcFunkeyHead1.gotoAndStop(id1);
      this._smcBoard._smcFunkeyHead0._visible = true;
      this._smcBoard._smcFunkeyHead1._visible = true;
   }
   function onEndLoaded()
   {
      super.showMe(false);
      ChineseCheckers.Main.getInstance()._cEventManager.removeEventListener("END_LOADED",this._fnDelegateFunction);
   }
}
