class airhockey.AIMallet extends airhockey.MovingObject
{
   var _bDefend;
   var _cOTPuck;
   var _cPuck;
   var _cTargetPuck;
   var _currentframe;
   var _nBottom;
   var _nDustDepth;
   var _nDustDepthMax;
   var _nEasing;
   var _nLeft;
   var _nMaxVel;
   var _nPuckPoint;
   var _nRadius;
   var _nRight;
   var _nTop;
   var _nXTarget;
   var _nYTarget;
   var _parent;
   var _smcMalletColor;
   var _x;
   var _y;
   var gotoAndStop;
   var mass;
   var nState;
   var stop;
   var vx;
   var vy;
   function AIMallet()
   {
      super();
      this.stop();
   }
   function onInitialize(cPuck, cOTPuck)
   {
      this._nRadius = 24;
      this._nLeft = 400;
      this._nRight = 785;
      var _loc2_ = 72;
      this._nTop = 112 + _loc2_;
      this._nBottom = 513 - _loc2_;
      this._nEasing = 0.5;
      this.newRound();
      this.vx = 0;
      this.vy = 0;
      this.mass = 7;
      this._nMaxVel = 10;
      this._cPuck = cPuck;
      this._cOTPuck = cOTPuck;
      this._bDefend = true;
      this._nXTarget = 660;
      this.nState = 0;
      this._nPuckPoint = 0;
      this._nDustDepth = 401;
      this._nDustDepthMax = 600;
   }
   function resetValues(nMalletID)
   {
      var _loc3_ = new Array(airhockey.GlobalDataManager.getInstance()._nMaxMallets);
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         _loc3_[_loc2_] = _loc2_;
         _loc2_ = _loc2_ + 1;
      }
      _loc3_.splice(nMalletID,1);
      var _loc4_ = _loc3_[arkadium.Utility.getRandom(0,_loc3_.length - 1)];
      _loc4_ = 1;
      airhockey.GlobalDataManager.getInstance()._nComputerMallet = _loc4_;
      this._smcMalletColor.gotoAndStop(_loc4_ + 1);
   }
   function moveToXTarget()
   {
      var _loc2_ = null;
      _loc2_ = this._nXTarget - this._x;
      if(Math.abs(_loc2_) > 1)
      {
         this.vx = _loc2_ * this._nEasing;
         if(Math.abs(this.vx) > this._nMaxVel)
         {
            this.vx = this.vx >= 0 ? this._nMaxVel : - this._nMaxVel;
         }
         this._x += this.vx;
      }
   }
   function moveToYTarget()
   {
      var _loc2_ = null;
      if(this._nYTarget < this._nTop + this._nRadius)
      {
         _loc2_ = this._nTop + this._nRadius - this._y;
      }
      else if(this._nYTarget > this._nBottom - this._nRadius)
      {
         _loc2_ = this._nBottom - this._nRadius - this._y;
      }
      else
      {
         _loc2_ = this._nYTarget - this._y;
      }
      if(Math.abs(_loc2_) > 1)
      {
         this.vy = _loc2_ * this._nEasing;
         if(Math.abs(this.vy) > this._nMaxVel)
         {
            this.vy = this.vy >= 0 ? this._nMaxVel : - this._nMaxVel;
         }
         this._y += this.vy;
      }
   }
   function isMalletRaised()
   {
      return this._currentframe != 1 ? true : false;
   }
   function newRound()
   {
      this.nState = 0;
      this._x = 560;
      this._y = 300;
      this.malletLifted(false);
   }
   function malletLifted(bLifted)
   {
      this.gotoAndStop(!bLifted ? 1 : 10);
      var _loc2_;
      if(bLifted)
      {
         this._parent.malletLifted(this);
         _loc2_ = 24;
         this._nTop = 112 + _loc2_;
         this._nBottom = 513 - _loc2_;
      }
      else
      {
         this._parent.malletDropped(this);
         _loc2_ = 72;
         this._nTop = 112 + _loc2_;
         this._nBottom = 513 - _loc2_;
      }
   }
   function distanceToPuck(mcPuck)
   {
      var _loc3_ = mcPuck._x - this._x;
      var _loc2_ = mcPuck._y - this._y;
      var _loc4_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
      return _loc4_;
   }
   function updateMovementOT()
   {
      if(this.nState == 0)
      {
         if(this._cPuck._x > this._nLeft)
         {
            if(this._cPuck._x < 750)
            {
               this.nState = 1;
               this._cTargetPuck = this._cPuck;
            }
         }
         else if(this._cOTPuck._x > this._nLeft)
         {
            if(this._cOTPuck._x < 750)
            {
               this.nState = 1;
               this._cTargetPuck = this._cOTPuck;
            }
         }
         this._nXTarget = 650;
         this._nYTarget = 225;
      }
      else if(this.nState == 1)
      {
         if(this._cTargetPuck._x < this._nLeft || this._cTargetPuck._x > 750)
         {
            this.nState = 0;
            this._nMaxVel = 10;
            this._nPuckPoint = 0;
         }
         else
         {
            this._nXTarget = this._cTargetPuck._x;
            this._nYTarget = this._cTargetPuck._y;
         }
      }
      this.moveToXTarget();
      this.moveToYTarget();
   }
   function updateMovement()
   {
      var _loc3_;
      var _loc2_;
      var _loc4_;
      if(this.nState == 0)
      {
         if(this._cPuck._x > this._nLeft)
         {
            if(Math.abs(this._cPuck.vx) < this._nMaxVel && Math.abs(this._cPuck.vy) < this._nMaxVel)
            {
               this.nState = 2;
               this.malletLifted(true);
            }
            else if(this._cPuck._x < 500)
            {
               this.nState = 1;
            }
         }
         this._nXTarget = 730;
         if(!(this._cPuck._y > 130 && this._cPuck._y < 320))
         {
            this._nYTarget = Stage.height / 2;
         }
      }
      else if(this.nState == 1)
      {
         if(this._cPuck._x < this._nLeft || this._cPuck._x > 500)
         {
            this.nState = 0;
            this._nMaxVel = 10;
            this._nPuckPoint = 0;
         }
         else
         {
            this._nXTarget = this._cPuck._x;
            this._nYTarget = this._cPuck._y + this._nPuckPoint;
         }
      }
      else if(this.nState == 2)
      {
         if(this._cPuck._x < this._nLeft)
         {
            this.nState = 0;
            this.malletLifted(false);
         }
         else
         {
            _loc3_ = this._cPuck._x - this._x;
            _loc2_ = this._cPuck._y - this._y;
            _loc4_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
            if(_loc4_ < this._cPuck._nRadius + this._nRadius / 2)
            {
               this.malletLifted(false);
               this.nState = 3;
            }
            else
            {
               this._nXTarget = this._cPuck._x;
               this._nYTarget = this._cPuck._y;
            }
         }
      }
      else if(this.nState == 3)
      {
         this._nXTarget = 500;
         this._nYTarget = Stage.height / 2;
         _loc3_ = this._nXTarget - this._x;
         _loc2_ = this._nYTarget - this._y;
         _loc4_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
         if(_loc4_ < 2)
         {
            this.nState = 4;
            this.malletLifted(true);
            this._cPuck.vx = this._cPuck.vy = 0;
         }
      }
      else if(this.nState == 4)
      {
         this._nXTarget = 600;
         this._nYTarget = Stage.height / 2;
         _loc3_ = this._nXTarget - this._x;
         _loc2_ = this._nYTarget - this._y;
         _loc4_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
         if(_loc4_ < 2)
         {
            this.malletLifted(false);
            this._nMaxVel = 50;
            this.nState = 1;
            this._nPuckPoint = Math.random() * (this._cPuck._nRadius * 2) - this._cPuck._nRadius;
            trace(this._nPuckPoint);
         }
      }
      this.moveToXTarget();
      this.moveToYTarget();
      this._parent.addDust(this);
   }
}
