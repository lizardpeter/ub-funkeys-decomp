class Utils
{
   function Utils()
   {
   }
   static function radToAng(_rad)
   {
      var _loc1_ = _rad * 180 / 3.141592653589793;
      return _loc1_;
   }
   static function angTorad(_ang)
   {
      var _loc1_ = _ang * 3.141592653589793 / 180;
      return _loc1_;
   }
   static function findPathLastPoint(_obj1, _obj2)
   {
      var _loc1_ = new Object();
      var _loc5_ = _obj2.x - _obj1.x;
      var _loc4_ = _obj2.y - _obj1.y;
      var _loc2_ = Math.atan2(_loc4_, _loc5_);
      trace(Utils.radToAng(_loc2_));
      _loc1_.x = _obj2.x + 800 * Math.cos(_loc2_);
      _loc1_.y = _obj2.y + 800 * Math.sin(_loc2_);
      return _loc1_;
   }
}
