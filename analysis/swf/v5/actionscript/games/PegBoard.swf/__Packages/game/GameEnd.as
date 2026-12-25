class game.GameEnd extends MovieClip
{
   var _btnScrim;
   var _cDM;
   var _mcLvlAnimation;
   var bPlaynig = false;
   function GameEnd()
   {
      super();
      this._cDM = game.DataManager.getInstance();
   }
   function onInitialize()
   {
   }
   function restartGame()
   {
      Key.removeListener(this);
      game.MainRadica.getInstance()._cEventManager.broadcastMessage("START_GAME");
   }
   function endGame()
   {
      if(this.bPlaynig)
      {
         return undefined;
      }
      this.bPlaynig = true;
      Key.addListener(this);
      this.gotoAndStop(2);
      this._btnScrim.useHandCursor = false;
   }
   function showScores()
   {
      var _loc3_;
      var _loc4_;
      _loc4_ = "_level" + String(this._cDM.nCurLevel);
      _loc3_ = this._cDM._oDataObj[_loc4_];
      var _loc6_ = _loc3_.xScores.attributes.leftBallScore;
      var _loc5_ = _loc6_ * this._cDM.nBallsLeft;
      this._mcLvlAnimation._sdtBallsLeft.text = this._cDM.nBallsLeft.toString() + " BALLS REMAINING =";
      this._mcLvlAnimation._sdtBonusPts.text = _loc5_.toString() + " BONUS POINTS";
      _root._parent.gameOver(this._cDM.getScore().toString());
      trace(this._cDM.getScore().toString());
      trace(this._cDM.getScore().toString());
      this._mcLvlAnimation._sdtScores.text = "SCORE: " + this._cDM.getScore().toString();
   }
   function showResult()
   {
      if(this._cDM.bWin)
      {
         this._mcLvlAnimation._mcLvlTxt._sdtTxtResult.text = "YOU WIN";
      }
      else
      {
         this._mcLvlAnimation._mcLvlTxt._sdtTxtResult.text = "GAME OVER";
      }
   }
   function onKeyDown()
   {
      if(Key.getCode() == 13)
      {
         this.thisPlay();
      }
   }
   function screened()
   {
      this._parent.fadeOutBoard();
   }
   function thisPlay()
   {
      this.bPlaynig = false;
      this.gotoAndPlay(7);
   }
   function loadGameEnd()
   {
      _root._parent.gameOver(this._cDM.getScore().toString());
   }
}
