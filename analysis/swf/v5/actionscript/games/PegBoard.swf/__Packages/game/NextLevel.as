class game.NextLevel extends MovieClip
{
   var _btnScrim;
   var _cDM;
   var _mcLvlAnimation;
   var bScreenShowed = false;
   function NextLevel()
   {
      super();
      this._cDM = game.DataManager.getInstance();
   }
   function showNLScreen()
   {
      if(this.bScreenShowed)
      {
         return undefined;
      }
      this.bScreenShowed = true;
      game.MainRadica.getInstance()._cSoundManager._sndLevelCompleteStart();
      this.gotoAndPlay(2);
      this._btnScrim.useHandCursor = false;
   }
   function screenReady()
   {
      this.continuePlay();
   }
   function continuePlay()
   {
      this.play();
      game.MainRadica.getInstance()._cEventManager.broadcastMessage("NEXT_LEVEL");
      this.bScreenShowed = false;
   }
   function showScores()
   {
      var _loc2_;
      var _loc3_;
      _loc3_ = "_level" + String(this._cDM.nCurLevel);
      _loc2_ = this._cDM._oDataObj[_loc3_];
      var _loc5_ = _loc2_.xScores.attributes.leftBallScore;
      var _loc4_ = _loc5_ * this._cDM.nBallsLeft;
      this._mcLvlAnimation._sdtBallsLeft.text = this._cDM.nBallsLeft.toString() + " BALLS REMAINING =";
      this._mcLvlAnimation._sdtBonusPts.text = _loc4_.toString() + " BONUS POINTS";
      this._mcLvlAnimation._sdtScores.text = "SCORE: " + this._cDM.getScore().toString();
   }
   function showLevelNum()
   {
      var _loc2_ = this._cDM.nCurLevel;
      this._mcLvlAnimation._mcLvlTxt._sdtLvlNum.text = _loc2_.toString();
   }
}
