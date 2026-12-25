class CHole extends CComponent
{
   var _alpha;
   var _name;
   var _parent;
   var _x;
   var _y;
   var arrStoredBalls;
   var blnLockGravity;
   var createEmptyMovieClip;
   var dT;
   var decTimes;
   var getNextHighestDepth;
   var mcDumb;
   var mcLaunchVector;
   var mcMask;
   var onEnterFrame;
   var place;
   var setMask;
   var vX;
   var vY;
   var x;
   var y;
   var blnInlet = true;
   var blnOutlet = true;
   var departureHole = " ";
   var blnTimeoutRelease = true;
   var departureTimeout = 2000;
   var departureSpeed = 2;
   var holeRadius = 10;
   var blnUseLaunchVector = true;
   var maxSpeed = 8;
   var appearanceDecayTime = 600;
   var disappearanceDecayTime = 400;
   var minEntranceSpeed = 0.2;
   var blnCheck = true;
   var blnHitCheck = false;
   var toHoleVelK = 0.6;
   function CHole()
   {
      super();
      this._parent.arrComponents.push(this);
      this._parent.arrComponentTypes.push("Hole");
      this._parent.arrHoles.push(this);
      this.mcLaunchVector._visible = false;
      this.createEmptyMovieClip("mcDumb",this.getNextHighestDepth());
      this.mcDumb.lineStyle(1);
      this.mcDumb.beginFill(16711680);
      var _loc3_ = this.holeRadius + this._parent.ballR;
      this.mcDumb.moveTo(- _loc3_,_loc3_);
      this.mcDumb.lineTo(_loc3_,_loc3_);
      this.mcDumb.lineTo(_loc3_,- _loc3_);
      this.mcDumb.lineTo(- _loc3_,- _loc3_);
      this.mcDumb.lineTo(- _loc3_,_loc3_);
      this.mcDumb.endFill;
      this.mcDumb._alpha = 0;
      this.arrStoredBalls = new Array();
      this.mcMask._visible = false;
   }
   function check(obj)
   {
      var _loc6_;
      var _loc4_;
      var _loc7_;
      var _loc5_;
      if(this.blnInlet && obj[this._name] != true)
      {
         _loc6_ = Math.sqrt(this._parent.sqr(obj.x - this._x) + this._parent.sqr(obj.y - this._y));
         if(_loc6_ < this.holeRadius && Math.sqrt(obj.vX * obj.vX + obj.vY * obj.vY) < this.maxSpeed)
         {
            obj[this._name] = true;
            trace("departureHole: " + this.departureHole);
            this._parent[this.departureHole].arrStoredBalls.push(obj);
            _loc4_ = Math.sqrt(this._parent.sqr(obj.vX) + this._parent.sqr(obj.vY));
            if(_loc4_ < this.minEntranceSpeed)
            {
               _loc4_ = this.minEntranceSpeed;
            }
            _loc7_ = this._parent.horAzim(this._x,this._y,obj.x,obj.y);
            obj.vX = Math.cos(_loc7_) * this.toHoleVelK * _loc4_;
            obj.vY = (- Math.sin(_loc7_)) * this.toHoleVelK * _loc4_;
            obj.blnLockGravity = true;
            _loc5_ = Math.ceil(this._parent.gameInterval * _loc6_ / (this.toHoleVelK * 0.8 * _loc4_));
            if(_loc5_ < 10)
            {
               _loc5_ = 10;
            }
            _global.setTimeout(this,"beginDecay",_loc5_,obj);
         }
      }
   }
   function beginDecay(obj)
   {
      this._parent.addScore(this,this.activateScore * this.scoreMultiplier);
      if(this.blnTimeoutRelease)
      {
         _global.setTimeout(this._parent[this.departureHole],"release",this.departureTimeout);
      }
      obj.vX *= 0.08;
      obj.vY *= 0.08;
      obj.setMask(this.mcMask);
      var _loc4_ = 1000 / this._parent.frameRate;
      obj.decTimes = Math.floor(this.disappearanceDecayTime / _loc4_);
      if(obj.decTimes == 0)
      {
         obj.decTimes = 1;
      }
      obj.dT = 0;
      obj.place = this.arrStoredBalls.length;
      obj.onEnterFrame = function()
      {
         this.dT += 1;
         this._alpha = 100 - this.dT / this.decTimes * 100;
         if(this.dT >= this.decTimes)
         {
            this._alpha = 0;
            this.vX = 0;
            this.vY = 0;
            this._x = -50;
            this._y = -50;
            this.x = -100 + this.place * 20;
            this.y = -100;
            delete this.onEnterFrame;
         }
      };
      this._parent[this._name + "Hit"](obj);
   }
   function release()
   {
      var thisBall = this.arrStoredBalls.shift();
      trace(thisBall._name + " released");
      thisBall[this._name] = true;
      thisBall.x = this._x + random(20) / 100;
      thisBall.y = this._y + random(20) / 100;
      thisBall.oldX = this._x;
      thisBall.oldY = this._y;
      thisBall.vX = 0.00003;
      thisBall.vY = 0.00003;
      var _loc2_ = 1000 / this._parent.frameRate;
      thisBall.decTimes = Math.floor(this.appearanceDecayTime / _loc2_);
      if(thisBall.decTimes == 0)
      {
         thisBall.decTimes = 1;
      }
      thisBall.dT = 0;
      if(this.blnUseLaunchVector)
      {
         thisBall.fvX = Math.sin(this.mcLaunchVector._rotation / 180 * 3.141592653589793) * this.departureSpeed;
         thisBall.fvY = (- Math.cos(this.mcLaunchVector._rotation / 180 * 3.141592653589793)) * this.departureSpeed;
      }
      else
      {
         thisBall.fvX = 0;
         thisBall.fvX = 0;
      }
      thisBall.onEnterFrame = function()
      {
         this.dT += 1;
         this._alpha = this.dT / this.decTimes * 100;
         if(this.dT >= this.decTimes)
         {
            this._alpha = 100;
            this.blnLockGravity = false;
            this.vX = thisBall.fvX;
            this.vY = thisBall.fvY;
            this.setMask(null);
            delete this.onEnterFrame;
         }
      };
      this._parent[this._name + "Release"](thisBall);
   }
   function reset(obj)
   {
      obj[this._name] = false;
   }
}
