class game.Bee extends MovieClip
{
   var bee1;
   var mcAManager;
   var nIntervalID;
   var nX;
   var nY;
   var bBingo = false;
   var sType = "BEE";
   var _bRest = true;
   var nPoints = 500;
   var bInGame = false;
   function Bee()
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
      this.gotoAndPlay(3);
      this.fly();
   }
   function reset()
   {
      this.bInGame = false;
      this.gotoAndStop(2);
      this.bee1.gotoAndStop(1);
      this.stopBuzz();
      this.rest();
   }
   function fly()
   {
      this.nIntervalID = _global.setInterval(this,"thisOnEnterFrame",50);
      this._bRest = false;
      this.playBuzz();
   }
   function rest()
   {
      this._bRest = true;
      this.stopBuzz();
      _global.clearInterval(this.nIntervalID);
   }
   function thisOnEnterFrame()
   {
      var _loc2_ = {x:0,y:0};
      this.bee1.localToGlobal(_loc2_);
      this.nX = _loc2_.x;
      this.nY = _loc2_.y;
   }
   function hited()
   {
      this.rest();
      this._parent.scorePoints(this.nPoints);
      this.stop();
      this.bee1.gotoAndStop(3);
      game.MainRadica.getInstance()._cSoundManager.getSoundInstance("_sndBeeHit").playSound();
   }
   function playBuzz()
   {
      game.MainRadica.getInstance()._cSoundManager.getSoundInstance("_sndBeeBuzz").playSound(1000);
   }
   function stopBuzz()
   {
      game.MainRadica.getInstance()._cSoundManager.getSoundInstance("_sndBeeBuzz").stopSound();
   }
   function finished()
   {
      this.bInGame = false;
      this.rest();
      this.mcAManager.extraFinished(this);
   }
   function changeColor()
   {
      var _loc1_ = random(3);
   }
}
