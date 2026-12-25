class game.Rolly extends MovieClip
{
   var _smcRolly;
   var mcAManager;
   var nIntervalID;
   var nX;
   var nY;
   var bBingo = false;
   var sType = "ROLLY";
   var _bRest = true;
   var nPoints = 1500;
   var bInGame = false;
   function Rolly()
   {
      super();
      this.nIntervalID = _global.setInterval(this,"initThis",40);
   }
   function initThis()
   {
      _global.clearInterval(this.nIntervalID);
      this.mcAManager = this._parent._mcAManager;
      this.mcAManager.registerExtra(this);
   }
   function onStart()
   {
      this.rest();
      this.gotoAndStop(1);
   }
   function go()
   {
      this.bInGame = true;
      this.roll();
   }
   function reset()
   {
      this.bInGame = false;
      this.gotoAndStop(1);
   }
   function roll()
   {
      this.play();
      this.nIntervalID = _global.setInterval(this,"thisOnEnterFrame",50);
      this._bRest = false;
   }
   function rest()
   {
      this._bRest = true;
      _global.clearInterval(this.nIntervalID);
   }
   function thisOnEnterFrame()
   {
      var _loc2_ = {x:0,y:0};
      this._smcRolly._mcCenter.localToGlobal(_loc2_);
      this.nX = _loc2_.x;
      this.nY = _loc2_.y;
   }
   function hited()
   {
      this.rest();
      this._parent.scorePoints(this.nPoints);
      this.stop();
      this._smcRolly.gotoAndPlay("hited");
      game.MainRadica.getInstance()._cSoundManager.getSoundInstance("_sndRollyHit").playSound();
   }
   function finished()
   {
      this.bInGame = false;
      this.rest();
      this.mcAManager.extraFinished(this);
   }
}
