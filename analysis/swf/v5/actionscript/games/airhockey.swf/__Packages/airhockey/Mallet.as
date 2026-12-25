class airhockey.Mallet extends airhockey.MovingObject
{
   var _bStuckLifted;
   var _currentframe;
   var _nBottom;
   var _nDustDepth;
   var _nDustDepthMax;
   var _nEasing;
   var _nLeft;
   var _nMaxVel;
   var _nRadius;
   var _nRight;
   var _nStuckCount;
   var _nTop;
   var _parent;
   var _smcGlow;
   var _smcMalletColor;
   var _x;
   var _y;
   var gotoAndStop;
   var mass;
   var onMouseDown;
   var onMouseUp;
   var stop;
   var vx;
   var vy;
   function Mallet()
   {
      super();
      this.stop();
   }
   function onInitialize()
   {
      this._nLeft = 12;
      this._nRight = 400;
      this._nRadius = 24;
      this._nEasing = 0.95;
      this.newRound();
      this.vx = 0;
      this.vy = 0;
      this.mass = 7;
      this._nMaxVel = 34;
      this._nDustDepth = 201;
      this._nDustDepthMax = 400;
      this._bStuckLifted = false;
      this._nStuckCount = 5;
      this.onMouseUp = this.dropMallet;
      this.onMouseDown = this.liftMallet;
   }
   function resetValues(nMalletID)
   {
      this._smcMalletColor.gotoAndStop(nMalletID + 1);
   }
   function updateMovement()
   {
      this.checkBoundaryCollisions();
   }
   function liftMallet()
   {
      if(this._smcGlow._visible)
      {
         return undefined;
      }
      this.gotoAndStop(10);
      this._parent.malletLifted(this);
      this.showGlow(false);
   }
   function dropMallet()
   {
      if(this._smcGlow._visible)
      {
         return undefined;
      }
      this.gotoAndStop(1);
      this._parent.malletDropped(this);
   }
   function pauseGame(bPause)
   {
      if(bPause)
      {
         this.dropMallet();
         delete this.onMouseUp;
         delete this.onMouseDown;
      }
      else
      {
         this.onMouseUp = this.dropMallet;
         this.onMouseDown = this.liftMallet;
      }
   }
   function isMalletRaised()
   {
      return this._currentframe != 1 ? true : false;
   }
   function newRound()
   {
      this.showGlow(true);
      this._x = 240;
      this._y = 300;
      this.gotoAndStop(1);
   }
   function showGlow(bShow)
   {
      this._smcGlow._visible = bShow;
      if(bShow)
      {
         this._smcGlow.play();
      }
      else
      {
         this._smcGlow.stop();
      }
   }
   function checkBoundaryCollisions()
   {
      var _loc4_ = this._parent._xmouse;
      var _loc3_ = null;
      if(_loc4_ < this._nLeft + this._nRadius)
      {
         _loc3_ = this._nLeft + this._nRadius - this._x;
      }
      else if(_loc4_ > this._nRight - this._nRadius)
      {
         _loc3_ = this._nRight - this._nRadius - this._x;
      }
      else
      {
         _loc3_ = _loc4_ - this._x;
      }
      if(Math.abs(_loc3_) > 1)
      {
         this.vx = _loc3_;
         if(Math.abs(this.vx) > this._nMaxVel)
         {
            this.vx = this.vx >= 0 ? this._nMaxVel : - this._nMaxVel;
         }
         this._x += this.vx;
      }
      else
      {
         this.vx = 0;
      }
      var _loc5_ = this._parent._ymouse;
      var _loc2_ = null;
      if(_loc5_ < this._nTop + this._nRadius)
      {
         _loc2_ = this._nTop + this._nRadius - this._y;
      }
      else if(_loc5_ > this._nBottom - this._nRadius)
      {
         _loc2_ = this._nBottom - this._nRadius - this._y;
      }
      else
      {
         _loc2_ = _loc5_ - this._y;
      }
      if(Math.abs(_loc2_) > 1)
      {
         this.vy = _loc2_;
         if(Math.abs(this.vy) > this._nMaxVel)
         {
            this.vy = this.vy >= 0 ? this._nMaxVel : - this._nMaxVel;
         }
         this._y += this.vy;
      }
      else
      {
         this.vy = 0;
      }
      this._parent.addDust(this);
   }
}
