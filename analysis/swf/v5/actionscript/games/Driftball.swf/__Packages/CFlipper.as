class CFlipper extends CObstacle
{
   var _name;
   var _parent;
   var _rotation;
   var _x;
   var _y;
   var mcFlipperAnimation;
   var mcFlipperCheck;
   var onEnterFrame;
   var deviation = 0.15707963267948966;
   var amplitude = 27;
   var flipperLength = 47;
   var blnLeft = false;
   var flipSpeed = 9;
   var pivotRadius = 7;
   var outwardCorrection = 0.2617993877991494;
   var blnFlipped = false;
   var blnFlipCalculated = false;
   var toFlip = false;
   var toRelease = false;
   var dx = null;
   var lf = null;
   var r = null;
   var alpha = null;
   var beta = null;
   var amplitudeRad = null;
   function CFlipper()
   {
      super();
      this._parent.arrComponents.pop();
      this._parent.arrComponentTypes.pop();
      this._parent.arrObstacles.pop();
      this._parent.arrComponents.push(this);
      this._parent.arrComponentTypes.push("Flipper");
      this._parent.arrFlippers.push(this);
      this.amplitudeRad = this.amplitude / 180 * 3.141592653589793;
      this.dx = (this._parent.ballR + this.pivotRadius) / Math.sin(this.amplitudeRad);
   }
   function flip()
   {
      this.mcFlipperAnimation.gotoAndStop(2);
      var _loc4_ = 0;
      var _loc2_;
      var _loc3_;
      while(_loc4_ < this._parent.arrBalls.length)
      {
         _loc2_ = this._parent.arrBalls[_loc4_];
         _loc3_ = {x:_loc2_.x,y:_loc2_.y};
         this._parent.localToGlobal(_loc3_);
         if(this.mcFlipperCheck.hitTest(_loc3_.x,_loc3_.y,true))
         {
            _loc2_._visible = false;
         }
         _loc4_ = _loc4_ + 1;
      }
      this.onEnterFrame = function()
      {
         if(this.blnFlipped)
         {
            this.calcFlip();
            if(this.blnLeft)
            {
               this._rotation = -2 * this.amplitude;
               this.mcFlipperAnimation._rotation = 2 * this.amplitude;
            }
            else
            {
               this._rotation = 2 * this.amplitude;
               this.mcFlipperAnimation._rotation = 180 - 2 * this.amplitude;
            }
            this.mcFlipperAnimation.gotoAndStop(3);
            delete this.onEnterFrame;
         }
         else
         {
            this.blnFlipped = true;
         }
      };
   }
   function calcFlip()
   {
      this.lf = !this.blnLeft ? 1 : -1;
      var _loc6_ = 0;
      var _loc2_;
      var _loc3_;
      var _loc5_;
      var _loc4_;
      var _loc8_;
      var _loc7_;
      while(_loc6_ < this._parent.arrBalls.length)
      {
         _loc2_ = this._parent.arrBalls[_loc6_];
         _loc2_._visible = true;
         if(this.flipAreaCheck(_loc2_,true))
         {
            _loc3_ = this._parent.horAzim(_loc2_.x,_loc2_.y,this._x,this._y);
            _loc5_ = 1.5707963267948966;
            if(this.r - this.dx < 3 * this._parent.ballR)
            {
               _loc5_ *= Math.sqrt((this.r - this.dx) / (3 * this._parent.ballR));
            }
            trace("dirInc  " + _loc5_);
            if(this.blnLeft)
            {
               _loc3_ += _loc5_;
               _loc3_ = _loc3_ + this.deviation * (1 - (this.r - this.dx) / this.flipperLength) - this.outwardCorrection;
               if(_loc3_ >= 6.283185307179586)
               {
                  _loc3_ -= 6.283185307179586;
               }
            }
            else
            {
               _loc3_ -= _loc5_;
               _loc3_ = _loc3_ - this.deviation * (1 - (this.r - this.dx) / this.flipperLength) + this.outwardCorrection;
            }
            _loc2_.vX = Math.cos(_loc3_) * this.flipSpeed * this.r / this.flipperLength;
            _loc2_.vY = (- Math.sin(_loc3_)) * this.flipSpeed * this.r / this.flipperLength;
            _loc4_ = Math.abs(0.7 * (this.r - this._parent.ballR - this.pivotRadius) / this.flipperLength);
            _loc8_ = Math.cos(_loc3_);
            _loc7_ = Math.sin(_loc3_);
            while(this.flipAreaCheck(_loc2_,true))
            {
               _loc2_.x += _loc4_ * _loc8_;
               _loc2_.y -= _loc4_ * _loc7_;
            }
            _loc2_.oldX = _loc2_.x;
            _loc2_.oldY = _loc2_.y;
            this._parent[this._name + "FlipHit"](_loc2_);
         }
         _loc6_ = _loc6_ + 1;
      }
      this.blnFlipCalculated = true;
      this._parent[this._name + "Flip"]();
   }
   function release()
   {
      this.mcFlipperAnimation.gotoAndStop(2);
      var _loc4_ = 0;
      var _loc2_;
      var _loc3_;
      while(_loc4_ < this._parent.arrBalls.length)
      {
         _loc2_ = this._parent.arrBalls[_loc4_];
         _loc3_ = {x:_loc2_.x,y:_loc2_.y};
         this._parent.localToGlobal(_loc3_);
         if(this.mcFlipperCheck.hitTest(_loc3_.x,_loc3_.y,true) && this.blnFlipCalculated)
         {
            _loc2_._visible = false;
         }
         else
         {
            _loc2_._visible = true;
         }
         _loc4_ = _loc4_ + 1;
      }
      this.onEnterFrame = function()
      {
         if(!this.blnFlipped)
         {
            this.calcRelease();
            this._rotation = 0;
            this.mcFlipperAnimation._rotation = 180 * (1 - Number(this.blnLeft));
            this.mcFlipperAnimation.gotoAndStop(1);
            delete this.onEnterFrame;
         }
         else
         {
            this.blnFlipped = false;
         }
      };
   }
   function calcRelease()
   {
      if(!this.blnFlipCalculated)
      {
         return undefined;
      }
      this.blnFlipCalculated = false;
      this.lf = !this.blnLeft ? 1 : -1;
      var i = 1;
      while(i <= this._parent.ballCnt)
      {
         var thisBall = eval("mcBall" + i);
         thisBall._visible = true;
         if(this.flipAreaCheck(thisBall,false) && this._name != "leftFlipper" && this._name != "rightFlipper")
         {
            var newDir = this._parent.horAzim(thisBall.x,thisBall.y,this._x,this._y);
            if(this.blnLeft)
            {
               newDir -= 1.5707963267948966;
               newDir = newDir - this.deviation * (1 - (this.r - this.dx) / this.flipperLength) + this.outwardCorrection;
               if(newDir >= 6.283185307179586)
               {
                  newDir -= 6.283185307179586;
               }
            }
            else
            {
               newDir += 1.5707963267948966;
               newDir = newDir + this.deviation * (1 - (this.r - this.dx) / this.flipperLength) - this.outwardCorrection;
            }
            thisBall.vX = Math.cos(newDir) * 0.6 * this.flipSpeed * this.r / this.flipperLength;
            thisBall.vY = (- Math.sin(newDir)) * 0.6 * this.flipSpeed * this.r / this.flipperLength;
            var dk = Math.abs(0.7 * (this.r - this._parent.ballR - this.pivotRadius) / this.flipperLength);
            var vNX = Math.cos(newDir);
            var vNY = Math.sin(newDir);
            while(this.flipAreaCheck(thisBall,false))
            {
               thisBall.x += dk * vNX;
               thisBall.y -= dk * vNY;
            }
            thisBall.oldX = thisBall.x;
            thisBall.oldY = thisBall.y;
            this._parent[this._name + "ReleaseHit"](thisBall);
         }
         i++;
      }
      this._parent[this._name + "Release"]();
   }
   function flipAreaCheck(thisBall, blnUp)
   {
      var _loc3_ = thisBall.x;
      var _loc2_ = thisBall.y;
      this.r = Math.sqrt(this._parent.sqr(this._x + this.lf * this.dx - _loc3_) + this._parent.sqr(this._y - _loc2_));
      var _loc5_;
      var _loc4_;
      if(this.r <= this.flipperLength + this._parent.ballR * 0.8 + this.dx)
      {
         if(blnUp)
         {
            _loc5_ = this._x + this.lf * this.dx;
            _loc4_ = this._y - this.pivotRadius * Math.sin(this.amplitudeRad);
         }
         else
         {
            _loc5_ = this._x + this.lf * this.dx - this.lf * 7;
            _loc4_ = this._y + 3.5 * this.pivotRadius * Math.sin(this.amplitudeRad);
         }
         this.alpha = this._parent.horAzim(_loc3_,_loc2_,_loc5_,_loc4_);
         this.beta = this._parent.horAzim(_loc3_,_loc2_,this._x,this._y);
         if(blnUp)
         {
            this.beta += this.amplitudeRad;
         }
         else
         {
            this.beta -= this.amplitudeRad;
         }
         if(this.blnLeft && (this.beta < 1.5707963267948966 + this.amplitudeRad || this.beta > 4.71238898038469) || !this.blnLeft && (this.beta > 1.5707963267948966 - this.amplitudeRad && this.beta < 4.71238898038469))
         {
            if(this.blnLeft && (this.alpha < this.amplitudeRad || this.alpha > 6.283185307179586 - this.amplitudeRad) || !this.blnLeft && this.alpha > 3.141592653589793 - this.amplitudeRad && this.alpha < 3.141592653589793 + this.amplitudeRad)
            {
               return true;
            }
         }
         return false;
      }
   }
}
