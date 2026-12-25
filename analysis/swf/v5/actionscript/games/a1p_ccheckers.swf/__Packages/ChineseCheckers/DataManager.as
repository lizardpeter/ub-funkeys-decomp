class ChineseCheckers.DataManager
{
   var _cSOM;
   var _nHighScore;
   var _nGameScore = 0;
   static var _cInstance = null;
   function DataManager()
   {
      this.manageSharedObject();
   }
   static function getInstance()
   {
      if(!_cInstance)
      {
         _cInstance = new ChineseCheckers.DataManager();
      }
      return _cInstance;
   }
   function manageSharedObject()
   {
      this._cSOM = ChineseCheckers.Main.getInstance()._cSharedObjectManager;
      this._nHighScore = this._cSOM.loadOrSetDefaultData("_nHighScore",500);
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
      if(this._nGameScore > this._nHighScore)
      {
         this._nHighScore = this._nGameScore;
         this._cSOM.saveData("_nHighScore",this._nHighScore);
      }
      trace(this._nHighScore);
   }
}
