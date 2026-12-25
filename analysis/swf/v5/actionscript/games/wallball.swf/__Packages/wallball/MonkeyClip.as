class wallball.MonkeyClip extends wallball.Clip3D
{
   var _bForward;
   var _bMouseMoving;
   var _currentframe;
   var _nXPos;
   var _nXTarget;
   var _nXVanishPoint;
   var _nZPos;
   var _parent;
   var _smcGlow;
   var _smcSugar;
   var _totalframes;
   var _x;
   var gotoAndPlay;
   var gotoAndStop;
   var nKeyXPos;
   var onEnterFrame;
   var stop;
   function MonkeyClip()
   {
      super();
      this.stop();
   }
   function onInitialize()
   {
      super.onInitialize(0,700,80);
      this._smcGlow.stop();
      this._smcSugar.stop();
      this.nKeyXPos = 0;
   }
   function raiseArm()
   {
      if(this._currentframe == 1)
      {
         this.gotoAndPlay(1);
         this._bForward = true;
         this.onEnterFrame = this.monitorArm;
      }
   }
   function dropArm()
   {
   }
   function monitorArm()
   {
      if(this._currentframe == 6)
      {
         this._parent.throwNow();
      }
      if(this._currentframe == this._totalframes)
      {
         this.onEnterFrame = undefined;
         this.gotoAndStop(1);
      }
   }
   function playGlow()
   {
      this._smcGlow.gotoAndPlay(1);
   }
   function playSugarRush()
   {
      this.playGlow();
      if(this._smcSugar._currentframe == 1)
      {
         this._smcSugar.gotoAndPlay(1);
      }
   }
   function didMonkeyCatch(nXPos, nZPos)
   {
      return nZPos <= 0 && nXPos > this._x - 121 && nXPos < this._x + 121;
   }
   function didCookieCollide(oCookie)
   {
      return oCookie._nZPos <= this._nZPos && oCookie._nXPos > this._nXPos - 100 && oCookie._nXPos < this._nXPos + 100;
   }
   function onMouseMove()
   {
      trace("moving");
      this._bMouseMoving = true;
   }
   function updateMovement()
   {
      var _loc2_;
      if(Key.isDown(37))
      {
         this._bMouseMoving = false;
         this._nXPos -= 25.3333;
         if(this._nXPos <= -350)
         {
            this._nXPos = -350;
         }
      }
      else if(Key.isDown(39))
      {
         this._bMouseMoving = false;
         this._nXPos += 25.3333;
         if(this._nXPos >= 350)
         {
            this._nXPos = 350;
         }
      }
      else if(this._bMouseMoving)
      {
         this._nXTarget = this._parent._xmouse - this._nXVanishPoint;
         _loc2_ = null;
         if(this._nXTarget <= -350)
         {
            _loc2_ = -350 - this._nXPos;
         }
         else if(this._nXTarget >= 350)
         {
            _loc2_ = 350 - this._nXPos;
         }
         else
         {
            _loc2_ = this._nXTarget - this._nXPos;
         }
         if(Math.abs(_loc2_) > 1)
         {
            this._nXPos += _loc2_ * 0.25;
         }
      }
      this.renderPerspective();
   }
}
