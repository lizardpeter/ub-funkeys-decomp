class grid.Board extends MovieClip
{
   var _cDM;
   var _sbtPointUp;
   function Board()
   {
      super();
   }
   function onInitialize()
   {
      this._cDM = grid.DataManager.getInstance();
      this._cDM.setScore(0);
      this._parent.setScore(0);
      this._sbtPointUp.onRelease = function()
      {
         this._parent.scorePoints();
      };
      this._sbtPointUp.onRollOver = function()
      {
         grid.Main.getInstance()._cSoundManager.rolloverSoundStart();
      };
      grid.Main.getInstance()._cSoundManager.musicSoundStart();
   }
   function onReset()
   {
      this.onInitialize();
   }
   function scorePoints()
   {
      grid.Main.getInstance()._cSoundManager.pointUpSoundStart();
      this._cDM.addToScore(100);
      this._parent.setScore(this._cDM.getScore());
   }
}
