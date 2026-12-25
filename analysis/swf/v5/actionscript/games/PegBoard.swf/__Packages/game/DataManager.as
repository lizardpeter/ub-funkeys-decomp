class game.DataManager
{
   var _aExtraOjcts;
   var _aPegs;
   var _oDataObj;
   var _xAnimation;
   var _xPegs;
   var nBallDiametr;
   var nBallRadius;
   var nBallXPos;
   var nBallYPos;
   var nBallsInGame;
   var nBounciness;
   var nBreakSpeed;
   var nGravity;
   var nCurLevel = 0;
   var _nGameScore = 0;
   var _oPegTypes = new Object();
   var sLvlEndCount = "greenPeg";
   var nAllPegs = 0;
   var nHitBonus = 0;
   var nPMMultiplier = 1;
   var _oCurData = new Object();
   var bWin = false;
   static var _cInstance = null;
   function DataManager()
   {
      this._oDataObj = new Object();
   }
   static function getInstance()
   {
      if(_cInstance == null)
      {
         _cInstance = new game.DataManager();
      }
      return _cInstance;
   }
   static function deleteInstance()
   {
      if(_cInstance)
      {
         delete _cInstance;
         _cInstance = undefined;
         Trace.info("GlobalDataManager instance deleted.");
      }
   }
   function getScore()
   {
      return this._nGameScore;
   }
   function setScore(nScore)
   {
      this._nGameScore = nScore;
   }
   function addToScore(nScore)
   {
      this._nGameScore += nScore;
   }
   function nextLevel()
   {
      this.nCurLevel++;
      this.levelSetup(this.nCurLevel);
   }
   function levelSetup(level)
   {
      var _loc3_;
      var _loc2_;
      this._oPegTypes = new Object();
      _loc3_ = "_level" + String(level);
      _loc2_ = this._oDataObj[_loc3_];
      this._oCurData = this._oDataObj[_loc3_];
      this.nBreakSpeed = _loc2_.nBreakSpeed;
      this.nGravity = _loc2_.nGravity;
      this.nBallsInGame = 0;
      this.nBounciness = _loc2_.nBounciness;
      this.nBallRadius = _loc2_.nBallRadius;
      this.nBallDiametr = _loc2_.nBallDiametr;
      this.nBallXPos = _loc2_.nBallXPos;
      this.nBallYPos = _loc2_.nBallYPos;
      this._xPegs = _loc2_.xPegs;
      this._xAnimation = _loc2_.xAnimat;
      this._aPegs = new Array();
      this._aExtraOjcts = new Array();
      this.nPMMultiplier = 1;
      this.bWin = false;
   }
}
