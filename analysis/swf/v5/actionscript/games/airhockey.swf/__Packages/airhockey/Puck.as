class airhockey.Puck extends airhockey.MovingObject
{
   var _bPuckHeld;
   var _bStuckLifted;
   var _nBottom;
   var _nBounce;
   var _nDustDepth;
   var _nDustDepthMax;
   var _nFriction;
   var _nLeft;
   var _nMaxVel;
   var _nRadius;
   var _nRight;
   var _nStuckCount;
   var _nTop;
   var _nXOffset;
   var _nYOffset;
   var _oHoldingMallet;
   var _parent;
   var _x;
   var _y;
   var mass;
   var vx;
   var vy;
   function Puck()
   {
      super();
   }
   function onInitialize()
   {
      this._nTop = 112;
      this._nBottom = 513;
      this._nLeft = 12;
      this._nRight = 785;
      this._nRadius = 19;
      this._nFriction = 0.98;
      this._nBounce = 0.75;
      this._nMaxVel = 35;
      this.vx = -5;
      this.vy = 0;
      this.mass = 5;
      this._bPuckHeld = false;
      this._nDustDepth = 10;
      this._nDustDepthMax = 200;
      this._nStuckCount = 5;
   }
   function holdPuck(oMallet, dx, dy)
   {
      this._oHoldingMallet = oMallet;
      this._nXOffset = dx;
      this._nYOffset = dy;
      this.vx = 0;
      this.vy = 0;
      this._bPuckHeld = true;
   }
   function resetValues()
   {
      this.newRound(false);
      this._bPuckHeld = false;
   }
   function updateMovement(bNearGoals)
   {
      if(this._bPuckHeld)
      {
         this._x = this._oHoldingMallet._x + this._nXOffset;
         this._y = this._oHoldingMallet._y + this._nYOffset;
      }
      else
      {
         if(this.vx > 0.5)
         {
            this.vx *= this._nFriction;
         }
         else
         {
            this.vx += Math.random() * 0.2 - 0.1;
         }
         if(this.vy > 0.5)
         {
            this.vy *= this._nFriction;
         }
         else
         {
            this.vy += Math.random() * 0.2 - 0.1;
         }
         if(Math.abs(this.vx) > this._nMaxVel)
         {
            this.vx = this.vx >= 0 ? this._nMaxVel : - this._nMaxVel;
         }
         if(Math.abs(this.vy) > this._nMaxVel)
         {
            this.vy = this.vy >= 0 ? this._nMaxVel : - this._nMaxVel;
         }
         this._x += this.vx;
         this._y += this.vy;
      }
      this._parent.addDust(this);
      return this.checkBoundaries(bNearGoals);
   }
   function checkBoundaries(bNearGoals)
   {
      if(this._bStuckLifted)
      {
         this._nStuckCount = this._nStuckCount - 1;
         if(this._nStuckCount <= 0)
         {
            this._parent._smcMallet1.dropMallet();
            this._bStuckLifted = false;
            this._nStuckCount = 5;
         }
      }
      var _loc4_ = this._parent._smcMallet1._x - this._x;
      var _loc5_ = this._parent._smcMallet1._y - this._y;
      var _loc3_ = Math.sqrt(_loc4_ * _loc4_ + _loc5_ * _loc5_);
      var _loc2_ = this._nRadius + this._parent._smcMallet1._nRadius + 20;
      trace("distMallet " + _loc3_);
      trace("distMalletMin " + _loc2_);
      var _loc7_;
      var _loc6_;
      if(bNearGoals)
      {
         if(this._x - this._nRadius > this._nRight)
         {
            return true;
         }
         if(this._x + this._nRadius < this._nLeft)
         {
            return true;
         }
      }
      else if(this._x + this._nRadius > this._nRight)
      {
         this._x = this._nRight - this._nRadius;
         this.vx *= - this._nBounce;
         airhockey.SoundController.getInstance().playPuckWall();
      }
      else if(this._x - this._nRadius < this._nLeft)
      {
         this._x = this._nLeft + this._nRadius;
         this.vx *= - this._nBounce;
         airhockey.SoundController.getInstance().playPuckWall();
         _loc7_ = this._parent._smcMallet1._x - this._parent._smcMallet1._nRadius - this._nLeft;
         _loc6_ = this._nRadius * 2 + this._parent._smcMallet1._nRadius;
         if(_loc7_ < _loc6_ && _loc3_ <= _loc2_)
         {
            this._parent._smcMallet1.liftMallet();
            this._bStuckLifted = true;
         }
      }
      if(this._y + this._nRadius > this._nBottom)
      {
         this._y = this._nBottom - this._nRadius;
         this.vy *= - this._nBounce;
         airhockey.SoundController.getInstance().playPuckWall();
         _loc7_ = this._nBottom - this._parent._smcMallet1._y + this._parent._smcMallet1._nRadius;
         _loc6_ = this._nRadius * 2 + this._parent._smcMallet1._nRadius;
         if(_loc7_ < _loc6_ && _loc3_ <= _loc2_)
         {
            this._parent._smcMallet1.liftMallet();
            this._bStuckLifted = true;
         }
      }
      else if(this._y - this._nRadius < this._nTop)
      {
         this._y = this._nTop + this._nRadius;
         this.vy *= - this._nBounce;
         airhockey.SoundController.getInstance().playPuckWall();
         _loc7_ = this._parent._smcMallet1._y - this._parent._smcMallet1._nRadius - this._nTop;
         _loc6_ = this._nRadius * 2 + this._parent._smcMallet1._nRadius;
         if(_loc7_ < _loc6_ && _loc3_ <= _loc2_)
         {
            this._parent._smcMallet1.liftMallet();
            this._bStuckLifted = true;
         }
      }
   }
   function newRound(bPlayerScored)
   {
      this._x = 400 + (!bPlayerScored ? -60 : 60);
      this._y = 300;
      this.vx = this.vy = 0;
   }
}
