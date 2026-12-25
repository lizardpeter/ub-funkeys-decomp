class CPlunger extends CComponent
{
   var _name;
   var _parent;
   var mcLaunchArea;
   var mcLaunchVector;
   var mcSpring;
   var maxSpeed = 15;
   var chargeTime = 1000;
   var blnCharging = false;
   var chargeIntID = null;
   var lastFrame = null;
   function CPlunger()
   {
      super();
      this._parent.arrComponents.push(this);
      this._parent.arrComponentTypes.push("Plunger");
      this._parent.arrPlungers.push(this);
      this.mcLaunchArea._visible = false;
   }
   function charge()
   {
      var _loc4_;
      var _loc2_;
      var _loc3_;
      if(!this.blnCharging)
      {
         this.blnCharging = true;
         this.mcSpring.gotoAndStop("charged");
         this.lastFrame = this.mcSpring._currentframe;
         this.mcSpring.gotoAndStop("released");
         this.chargeIntID = setInterval(this,"moveSpring",Math.ceil(this.chargeTime / (this.lastFrame - 1)));
         _loc4_ = 0;
         while(_loc4_ < this._parent.arrBalls.length)
         {
            _loc2_ = this._parent.arrBalls[_loc4_];
            _loc3_ = {x:_loc2_.x,y:_loc2_.y};
            this._parent.localToGlobal(_loc3_);
            if(this.mcLaunchArea.hitTest(_loc3_.x,_loc3_.y,true))
            {
               this._parent[this._name + "Charge"](_loc2_);
            }
            _loc4_ = _loc4_ + 1;
         }
      }
   }
   function moveSpring()
   {
      this.mcSpring.gotoAndStop(this.mcSpring._currentframe + 1);
      if(this.mcSpring._currentframe == this.lastFrame)
      {
         clearInterval(this.chargeIntID);
      }
      updateAfterEvent();
   }
   function launch()
   {
      var _loc5_;
      var _loc2_;
      var _loc4_;
      var _loc3_;
      if(this.blnCharging)
      {
         this.blnCharging = false;
         clearInterval(this.chargeIntID);
         _loc5_ = 0;
         while(_loc5_ < this._parent.arrBalls.length)
         {
            _loc2_ = this._parent.arrBalls[_loc5_];
            _loc4_ = {x:_loc2_.x,y:_loc2_.y};
            this._parent.localToGlobal(_loc4_);
            if(this.mcLaunchArea.hitTest(_loc4_.x,_loc4_.y,true))
            {
               _loc2_.power = this.mcSpring._currentframe / this.lastFrame;
               if(_loc2_.power < 0.1)
               {
                  _loc2_.power = 0.1;
               }
               _loc3_ = 0;
               if(this.mcLaunchVector._rotation != undefined)
               {
                  _loc3_ = this.mcLaunchVector._rotation / 180 * 3.141592653589793;
               }
               _loc2_.vX = Math.sin(_loc3_) * this.maxSpeed * _loc2_.power + 0.01;
               _loc2_.vY = (- Math.cos(_loc3_)) * this.maxSpeed * _loc2_.power;
               _loc2_.blnLockMovement = false;
               _loc2_.blnLockGravity = false;
               this._parent[this._name + "Launch"](_loc2_);
            }
            _loc5_ = _loc5_ + 1;
         }
         this._parent.playSound(this._parent.sndLaunch,0,1,this.mcSpring._currentframe / this.lastFrame * 90 + 10);
         this.mcSpring.gotoAndStop("released");
      }
   }
}
