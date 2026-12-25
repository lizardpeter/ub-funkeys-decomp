class airhockey.GlobalDataManager
{
   var _bAmbientOn;
   var _bHelpOn;
   var _bPracticeMode;
   var _bShowAnims;
   var _bShowContinue;
   var _bSoundOn;
   var _nFinalScore;
   var _nP1Score;
   var _nP2Score;
   var _nSecondsRemaining;
   var _sPlayer1Name;
   var _sPlayer2Name;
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
      this._bHelpOn = _loc2_.data.bShowHelp != undefined ? _loc2_.data.bShowHelp : true;
      this._bShowAnims = _loc2_.data.bShowAnims != undefined ? _loc2_.data.bShowAnims : true;
      this._bShowContinue = _loc2_.data.bShowCont != undefined ? _loc2_.data.bShowCont : true;
   }
   static function getInstance()
   {
      if(!_cInstance)
      {
         _cInstance = new airhockey.GlobalDataManager();
      }
      return _cInstance;
   }
   static function deleteInstance()
   {
      if(_cInstance)
      {
         delete _cInstance;
         _cInstance = undefined;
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
