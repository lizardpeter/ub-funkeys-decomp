class game.Mosquito extends MovieClip
{
   var _bInPause;
   var _smcMosq;
   var mcAManager;
   var mcCenter;
   var nIntervalID;
   var nX;
   var nY;
   var onEnterFrame;
   var bBingo = true;
   var sType = "MOSQUITO";
   var _bRest = true;
   var bInGame = false;
   function Mosquito()
   {
      super();
      this.nIntervalID = _global.setInterval(this,"initThis",40);
   }
   function initThis()
   {
      _global.clearInterval(this.nIntervalID);
      this._bInPause = false;
      this.mcCenter = this._smcMosq._smcMosq1._smcMosq2._mcCenter;
      this.mcAManager = this._parent._mcAManager;
      this.mcAManager.registerExtra(this);
   }
   function thisOnEnterFrame()
   {
      if(this._bInPause)
      {
         return undefined;
      }
      var _loc2_ = {x:0,y:0};
      this.mcCenter.localToGlobal(_loc2_);
      this.nX = _loc2_.x;
      this.nY = _loc2_.y;
   }
   function onStart()
   {
      this.rest();
      this.gotoAndStop(1);
   }
   function go()
   {
      this.bInGame = true;
      this.gotoAndPlay(2);
      this.fly();
   }
   function reset()
   {
      this.bInGame = false;
      this.gotoAndStop(1);
   }
   function fly()
   {
      this.onEnterFrame = mx.utils.Delegate.create(this,this.thisOnEnterFrame);
      this._bRest = false;
      this.playBuzz();
   }
   function rest()
   {
      this.rrest();
   }
   function rrest()
   {
      this.stopBuzz();
      delete this.onEnterFrame;
      _global.clearInterval(this.nIntervalID);
      this._bRest = true;
   }
   function hited()
   {
      this._smcMosq._smcMosq1._smcMosq2.gotoAndPlay("hit");
      this.playBingo();
   }
   function playBingo()
   {
      game.MainRadica.getInstance()._cSoundManager.getSoundInstance("_sndBallMosquito").playSound();
   }
   function playBuzz()
   {
   }
   function stopBuzz()
   {
   }
   function thisFin()
   {
      this.exeFin();
   }
   function exeFin()
   {
      this.mcAManager.extraFinished(this);
      this.rrest();
   }
   function finish()
   {
      this.bInGame = false;
      this.rrest();
      this.mcAManager.extraFinished(this);
   }
   function pauseMe(state)
   {
      this._bInPause = state;
   }
   function changeColor()
   {
      var _loc3_ = random(3);
      var _loc2_ = 0;
      if(_loc3_ == 1)
      {
         _loc2_ = -180;
      }
      else if(_loc3_ == 2)
      {
         _loc2_ = 91;
      }
      trace("changeColor " + myList[0]);
      var myList = this.filters;
      myList[0].hue = _loc2_;
      this.filters = myList;
   }
}
