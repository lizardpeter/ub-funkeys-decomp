class Daikiri.Physics.Base.Vector
{
   function Vector(px, py) /*: 4 3 2 */
   {
      this.x = px;
      this.y = py;
   }
   function setTo(px, py) /*: 4 3 2 */
   {
      this.x = px;
      this.y = py;
   }
   function copy(v)
   {
      this.x = v.x;
      this.y = v.y;
   }
   function dot(v)
   {
      return this.x * v.x + this.y * v.y;
   }
   function cross(v)
   {
      return this.x * v.y - this.y * v.x;
   }
   function plus(v)
   {
      this.x += v.x;
      this.y += v.y;
      return this;
   }
   function plusNew(v)
   {
      return new Daikiri.Physics.Base.Vector(this.x + v.x, this.y + v.y);
   }
   function minus(v)
   {
      this.x -= v.x;
      this.y -= v.y;
      return this;
   }
   function minusNew(v)
   {
      return new Daikiri.Physics.Base.Vector(this.x - v.x, this.y - v.y);
   }
   function mult(s)
   {
      this.x *= s;
      this.y *= s;
      return this;
   }
   function multNew(s)
   {
      return new Daikiri.Physics.Base.Vector(this.x * s, this.y * s);
   }
   function distance(v)
   {
      var _loc3_ = this.x - v.x;
      var _loc2_ = this.y - v.y;
      return Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
   }
   function normalize()
   {
      var _loc2_ = Math.sqrt(this.x * this.x + this.y * this.y);
      this.x /= _loc2_;
      this.y /= _loc2_;
      return this;
   }
   function magnitude()
   {
      return Math.sqrt(this.x * this.x + this.y * this.y);
   }
   function IsNull()
   {
      return this.x == 0 && this.y == 0;
   }
   function project(b)
   {
      var _loc5_ = this.dot(b);
      var _loc4_ = b.x * b.x + b.y * b.y;
      var _loc3_ = new Daikiri.Physics.Base.Vector(0, 0);
      _loc3_.x = _loc5_ / _loc4_ * b.x;
      _loc3_.y = _loc5_ / _loc4_ * b.y;
      return _loc3_;
   }
   function getAngle(v)
   {
      var _loc3_ = this.dot(v) / (this.magnitude() * v.magnitude());
      return this.x * v.y - v.x * this.y > 0 ? Math.acos(_loc3_) : -Math.acos(_loc3_);
   }
   static function CreateVector(angle, magnitude)
   {
      var _loc2_ = Math.cos(angle) * magnitude;
      var _loc1_ = -Math.sin(angle) * magnitude;
      return new Daikiri.Physics.Base.Vector(_loc2_, _loc1_);
   }
   function getOrtogonal()
   {
      return new Daikiri.Physics.Base.Vector(-this.y, this.x);
   }
   function ToString()
   {
      return "X:" + this.x + " Y:" + this.y + " mag: " + this.magnitude();
   }
   function horAzim()
   {
      var _loc2_ = Math.atan(this.y / this.x);
      if(this.x < 0)
      {
         _loc2_ += 3.141592653589793;
      }
      return _loc2_;
   }
}
