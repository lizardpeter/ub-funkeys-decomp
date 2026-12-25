class CCar extends MovieClip
{
   var RAD = 57.29577951308232;
   var ha_array = new Array({fr: 1, a: 0, xs: 103, ys: 120, x: -106, y: -37}, {fr: 3, a: -3, xs: 103, ys: 120, x: -108, y: -31}, {fr: 5, a: -6, xs: 103, ys: 120, x: -109, y: -25}, {fr: 7, a: -9, xs: 103, ys: 120, x: -110, y: -19}, {fr: 9, a: -12, xs: 103, ys: 120, x: -111, y: -14}, {fr: 11, a: -15, xs: 103, ys: 120, x: -112, y: -7}, {fr: 13, a: -18, xs: 103, ys: 120, x: -112, y: -3}, {fr: 15, a: -21, xs: 100, ys: 120, x: -110, y: 2}, {fr: 17, a: -24, xs: 97, ys: 120, x: -108, y: 6}, {fr: 19, a: -27, xs: 92, ys: 138, x: -106, y: 3}, {fr: 21, a: -35, xs: 86, ys: 142, x: -100, y: 12}, {fr: 23, a: -43, xs: 82, ys: 153, x: -100, y: 17}, {fr: 25, a: -47, xs: 75, ys: 158, x: -91, y: 19}, {fr: 27, a: -64, xs: 68, ys: 158, x: -76, y: 35}, {fr: 29, a: -74, xs: 70, ys: 165, x: -72, y: 49}, {fr: 31, a: -90, xs: 68, ys: 170, x: -54, y: 67}, {fr: 33, a: -96, xs: 70, ys: 165, x: -43, y: 70}, {fr: 35, a: -102, xs: 68, ys: 158, x: -35, y: 72}, {fr: 37, a: -120, xs: 71, ys: 163, x: -9, y: 81}, {fr: 39, a: -135, xs: 73, ys: 163, x: 20, y: 83}, {fr: 41, a: -140, xs: 78, ys: 154, x: 31, y: 84}, {fr: 43, a: -146, xs: 81, ys: 154, x: 43, y: 82}, {fr: 45, a: -152, xs: 81, ys: 154, x: 51, y: 77}, {fr: 47, a: -159, xs: 86, ys: 146, x: 69, y: 72}, {fr: 49, a: -164, xs: 91, ys: 140, x: 81, y: 64}, {fr: 51, a: -166, xs: 96, ys: 129, x: 89, y: 64}, {fr: 53, a: -169, xs: 99, ys: 129, x: 95, y: 58}, {fr: 55, a: -169, xs: 99, ys: 129, x: 93, y: 57}, {fr: 57, a: 6, xs: 103, ys: 120, x: -119, y: -51}, {fr: 59, a: 3, xs: 103, ys: 120, x: -120, y: -45}, {fr: 61, a: 0, xs: 103, ys: 120, x: -121, y: -37}, {fr: 63, a: -3, xs: 103, ys: 120, x: -123, y: -31}, {fr: 65, a: -6, xs: 103, ys: 120, x: -121, y: -25}, {fr: 67, a: -9, xs: 103, ys: 120, x: -122, y: -19}, {fr: 69, a: -12, xs: 103, ys: 120, x: -123, y: -13}, {fr: 71, a: -15, xs: 103, ys: 120, x: -123, y: -7}, {fr: 73, a: -18, xs: 103, ys: 120, x: -123, y: -1}, {fr: 75, a: -21, xs: 103, ys: 120, x: -125, y: 8}, {fr: 77, a: -24, xs: 97, ys: 120, x: -116, y: 10}, {fr: 79, a: -27, xs: 92, ys: 138, x: -112, y: 10}, {fr: 81, a: -35, xs: 86, ys: 142, x: -106, y: 21}, {fr: 83, a: -43, xs: 82, ys: 153, x: -101, y: 28}, {fr: 85, a: -47, xs: 75, ys: 158, x: -94, y: 28}, {fr: 87, a: -55, xs: 72, ys: 165, x: -90, y: 34}, {fr: 89, a: -71, xs: 68, ys: 172, x: -79, y: 53}, {fr: 91, a: -90, xs: 68, ys: 170, x: -55, y: 73}, {fr: 93, a: -96, xs: 70, ys: 165, x: -43, y: 80}, {fr: 95, a: -111, xs: 71, ys: 159, x: -18, y: 90}, {fr: 97, a: -120, xs: 71, ys: 163, x: -4, y: 91}, {fr: 99, a: -135, xs: 73, ys: 163, x: 24, y: 91}, {fr: 101, a: -140, xs: 78, ys: 154, x: 36, y: 94}, {fr: 103, a: -146, xs: 81, ys: 154, x: 49, y: 92}, {fr: 105, a: -159, xs: 83, ys: 154, x: 73, y: 82}, {fr: 107, a: -154, xs: 90, ys: 140, x: 75, y: 84}, {fr: 109, a: -164, xs: 92, ys: 140, x: 89, y: 73}, {fr: 111, a: -169, xs: 96, ys: 129, x: 102, y: 64}, {fr: 113, a: 9, xs: 103, ys: 120, x: -101, y: -51}, {fr: 115, a: 6, xs: 103, ys: 120, x: -101, y: -46}, {fr: 117, a: 3, xs: 103, ys: 120, x: -101, y: -39}, {fr: 119, a: 3, xs: 103, ys: 120, x: -101, y: -39});
   function CCar()
   {
      super();
      this.init();
   }
   function init() /*: 4 */
   {
      this.owner = this._parent;
      this.node = null;
      this.nAngle = 0;
      this.vSpeed = {x: 0, y: 0};
      this.nStep = 0;
      this.isVisible = false;
      this.isMoving = false;
      this.initSFX();
      this.watch("isVisible", this.onVisibleChanged, this);
   }
   function initSFX(Void)
   {
      CLogger.trace("CCar::initSFX:");
      this.attachMovie("soundfx_mc", "engine_sfx", 20);
      this.engine_sfx.init("close_car2");
      this.owner.addSFXSound(this.engine_sfx);
      this.attachMovie("soundfx_mc", "tires_sfx", 21);
      this.tires_sfx.init("tire1");
      this.owner.addSFXSound(this.tires_sfx);
   }
   function setActive(__flag)
   {
      if(__flag == null)
      {
         return;
      }
      this.isActive = __flag;
   }
   function setCheckPoints(__xml) /*: 16 14 */
   {
      if(__xml == null)
      {
         return;
      }
      this.checkPoints_array = new Array();
      var _loc15_ = __xml.childNodes.length;
      for(var _loc3_ = 0; _loc3_ < _loc15_; _loc3_++)
      {
         _loc2_ = __xml.childNodes[_loc3_];
         if(_loc2_.nodeName.toLowerCase() == "point")
         {
            _loc8_ = parseInt(_loc2_.attributes.order);
            _loc7_ = Number(_loc2_.attributes.x);
            _loc6_ = Number(_loc2_.attributes.y);
            _loc4_ = _loc2_.attributes.speed == null ? 1 : Number(_loc2_.attributes.speed);
            _loc5_ = _loc2_.attributes.angle == null ? null : Number(_loc2_.attributes.angle);
            this.checkPoints_array.push({order: _loc8_, x: _loc7_, y: _loc6_, speed: _loc4_, angle: _loc5_});
         }
      }
      this.checkPoints_array.sortOn("order", Array.NUMERIC);
      CLogger.trace("CCar::setCheckPoints: " + this.checkPoints_array.length);
   }
   function loadAvatar(__url)
   {
      if(__url == null || __url == "")
      {
         return;
      }
      if(this.container_mc == null)
      {
         this.createEmptyMovieClip("container_mc", 1);
      }
      this.container_mc.loadMovie(__url);
   }
   function setStartPoint(__index)
   {
      this.cpIndex = __index;
      this.nStep = 0;
      this.targetPoint = this.checkPoints_array[this.cpIndex];
   }
   function startCar(Void)
   {
      if(this.targetPoint == null)
      {
         this.setStartPoint(0);
      }
      this.onEnterFrame = this.driveCar;
      this.isMoving = true;
   }
   function stopCar(Void)
   {
      this.isMoving = false;
   }
   function driveCar(Void) /*: 7 0 */
   {
      if(!this.isMoving)
      {
         return;
      }
      if(this.nStep <= 0)
      {
         _loc4_ = this.targetPoint.speed;
         this._x = this.targetPoint.x;
         this._y = this.targetPoint.y;
         this.cpIndex = this.cpIndex + 1 >= this.checkPoints_array.length ? 0 : this.cpIndex + 1;
         this.targetPoint = this.checkPoints_array[this.cpIndex];
         this.nStep = this.checkPoints_array[this.cpIndex].speed;
         _loc3_ = this.targetPoint.x - this._x;
         _loc2_ = this.targetPoint.y - this._y;
         this.vSpeed = {x: _loc3_ / this.nStep, y: _loc2_ / this.nStep};
         if(this.targetPoint.angle == null)
         {
            this.nAngle = Math.atan2(_loc2_ * 2, _loc3_) * this.RAD;
            this.nAngle = this.nAngle < 0 ? Math.abs(this.nAngle) : 360 - this.nAngle;
            this.targetPoint.angle = this.nAngle;
         }
         else
         {
            this.nAngle = this.targetPoint.angle;
         }
         if(this.isVisible)
         {
            if(this.targetPoint.speed > 1)
            {
               this.engine_sfx.playSound(1);
            }
            else if(this.targetPoint.speed == 1 && _loc4_ > 1)
            {
               this.tires_sfx.playSound(1);
            }
         }
         this.renderCar();
      }
      this._x += this.vSpeed.x;
      this._y += this.vSpeed.y;
      this.nStep--;
      this.owner.dispatchRCCarsNode({x: this._x, y: this._y}, this);
   }
   function renderCar(Void)
   {
      var _loc2_ = Math.floor(this.nAngle / 6);
      if(this.ha_array[_loc2_] != null)
      {
         this.container_mc.ha._rotation = this.ha_array[_loc2_].a;
         this.container_mc.ha._xscale = this.ha_array[_loc2_].xs;
         this.container_mc.ha._yscale = this.ha_array[_loc2_].ys;
         this.container_mc.ha._x = this.ha_array[_loc2_].x;
         this.container_mc.ha._y = this.ha_array[_loc2_].y;
      }
      var _loc3_ = Math.round(this.nAngle / 3) + 1;
      this.container_mc.gotoAndStop(_loc3_);
   }
   function onVisibleChanged(prop, oldVal, newVal, owner) /*: 4 0 3 2 1 */
   {
      if(oldVal != newVal)
      {
         if(newVal == true)
         {
            if(owner.targetPoint.speed > 1)
            {
               owner.engine_sfx.playSound(1);
            }
            else
            {
               owner.tires_sfx.playSound(1);
            }
         }
      }
      return newVal;
   }
}
