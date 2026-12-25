class airhockey.GlobalDataManager
{
   static var _cInstance = null;
   function GlobalDataManager()
   {
      this._bPracticeMode = true;
      this._sPlayer1Name = "Human";
      this._sPlayer2Name = "Computer";
      this._nP1Score = 0;
      this._nP2Score = 0;
      var _loc2_ = SharedObject.getLocal("AHOptions");
      CLogger.trace("so.data.bShowHelp " + _loc2_.data.bShowHelp);
      this._bAmbientOn = true;
      this._bSoundOn = true;
      this._bHelpOn = _loc2_.data.bShowHelp == undefined ? true : _loc2_.data.bShowHelp;
      this._bShowAnims = _loc2_.data.bShowAnims == undefined ? true : _loc2_.data.bShowAnims;
      this._bShowContinue = _loc2_.data.bShowCont == undefined ? true : _loc2_.data.bShowCont;
   }
   static function getInstance()
   {
      if(!airhockey.GlobalDataManager._cInstance)
      {
         airhockey.GlobalDataManager._cInstance = new airhockey.GlobalDataManager();
      }
      return airhockey.GlobalDataManager._cInstance;
   }
   static function deleteInstance()
   {
      if(airhockey.GlobalDataManager._cInstance)
      {
         delete airhockey.GlobalDataManager._cInstance;
         airhockey.GlobalDataManager._cInstance = undefined;
         CLogger.trace("GlobalDataManager instance deleted.");
      }
   }
   function setAmbientOption(bOn)
   {
   }
   function setSoundOption(bOn)
   {
   }
   function setHelpOption(bOn)
   {
   }
   function setAnimOption(bOn)
   {
   }
   function setContOption(bOn)
   {
   }
   function resetFinalScore()
   {
      this._nFinalScore = 0;
   }
   function calculateScore()
   {
      var _loc2_ = this._nP1Score * 1000;
      if(this._nP1Score > this._nP2Score)
      {
         _loc2_ += (this._nP1Score - this._nP2Score) * 1000;
         _loc2_ += this._nSecondsRemaining * 100;
      }
      trace("CALC: " + this._nP1Score + ", " + this._nSecondsRemaining);
      this._nFinalScore += _loc2_;
      trace("FIANL: " + this._nFinalScore);
   }
   function calculateFinalScore()
   {
      return this._nFinalScore;
   }
}
