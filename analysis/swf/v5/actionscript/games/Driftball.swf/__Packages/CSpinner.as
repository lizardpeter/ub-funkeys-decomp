class CSpinner extends CComponent
{
   var _name;
   var _parent;
   var mcCheckArea;
   var mcSpinAnimation;
   var agility = 0.4;
   var animationFrames = 7;
   var decaySpeed = 1;
   var rotationScore = 1;
   var spinSpeed = null;
   var decay = 1;
   var blnSpinning = false;
   var blnSpinDown = false;
   var blnDoSpin = false;
   var blnEnabled = true;
   var blnCheck = true;
   var blnHitCheck = true;
   function CSpinner()
   {
      super();
      this._parent.arrComponents.push(this);
      this._parent.arrComponentTypes.push("Spinner");
      this._parent.arrSaucers.push(this);
      this.mcCheckArea._visible = false;
   }
   function activate(thisBall)
   {
      var _loc4_;
      var _loc5_;
      if(!this.blnSpinning)
      {
         _loc4_ = this._parent.horAzim(thisBall.vX,thisBall.vY,0,0);
         _loc5_ = Math.sqrt(this._parent.sqr(thisBall.vX) + this._parent.sqr(thisBall.vY));
         this.spinSpeed = 100 / Math.abs(this.agility * _loc5_ * Math.sin(_loc4_ + this.mcSpinAnimation._rotation));
         this.decay = 1;
         this.blnSpinning = true;
         this.blnDoSpin = true;
         this._parent.addScore(this,this.activateScore * this.scoreMultiplier);
         if(_loc4_ + this.mcSpinAnimation._rotation > 0 && _loc4_ + this.mcSpinAnimation._rotation < 3.141592653589793)
         {
            this.blnSpinDown = false;
            _global.setTimeout(this,"spinUp",Math.floor(this.spinSpeed / this.decay));
         }
         else
         {
            this.blnSpinDown = true;
            _global.setTimeout(this,"spinDown",Math.floor(this.spinSpeed / this.decay));
         }
         this._parent[this._name + "Hit"](thisBall);
      }
   }
   function reset()
   {
      this.blnSpinning = false;
   }
   function spinUp()
   {
      trace("spinUp");
      if(this.blnSpinDown)
      {
         return undefined;
      }
      var _loc3_ = Math.floor(this.spinSpeed / this.decay);
      if(this.mcSpinAnimation._currentframe > 1)
      {
         this.mcSpinAnimation.gotoAndStop(this.mcSpinAnimation._currentframe - 1);
      }
      else
      {
         this._parent.addScore(this,this.rotationScore * this.scoreMultiplier);
         if(_loc3_ > 300)
         {
            this._parent[this._name + "Stop"]();
            this.blnSpinning = false;
            trace("stop spinning");
            this.blnDoSpin = false;
            return undefined;
         }
         this.mcSpinAnimation.gotoAndStop(this.animationFrames);
      }
      this.decay -= 0.03 * this.decaySpeed;
      if(this.decay < 0.02)
      {
         this.decay = 0.02;
      }
      if(_loc3_ > 400)
      {
         _loc3_ = 400;
      }
      if(this.blnDoSpin)
      {
         _global.setTimeout(this,"spinUp",_loc3_);
      }
      updateAfterEvent();
   }
   function spinDown()
   {
      trace("spinDown");
      if(!this.blnSpinDown)
      {
         return undefined;
      }
      var _loc3_ = Math.floor(this.spinSpeed / this.decay);
      if(this.mcSpinAnimation._currentframe < this.animationFrames)
      {
         this.mcSpinAnimation.gotoAndStop(this.mcSpinAnimation._currentframe + 1);
      }
      else
      {
         this._parent.addScore(this,this.rotationScore * this.scoreMultiplier);
         this.mcSpinAnimation.gotoAndStop(1);
         if(_loc3_ > 300)
         {
            this._parent[this._name + "Stop"]();
            this.blnSpinning = false;
            trace("stop spinning");
            this.blnDoSpin = false;
            return undefined;
         }
      }
      this.decay -= 0.03 * this.decaySpeed;
      if(this.decay < 0.02)
      {
         this.decay = 0.02;
      }
      if(_loc3_ > 400)
      {
         _loc3_ = 400;
      }
      if(this.blnDoSpin)
      {
         _global.setTimeout(this,"spinDown",_loc3_);
      }
      updateAfterEvent();
   }
}
