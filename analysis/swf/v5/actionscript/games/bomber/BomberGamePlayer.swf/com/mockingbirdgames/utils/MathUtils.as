package com.mockingbirdgames.utils
{
   import flash.geom.Point;
   
   public class MathUtils
   {
      
      public function MathUtils()
      {
         super();
      }
      
      private static function findCentroidFromCoords(param1:Array) : Object
      {
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_.push(new Point(param1[_loc3_],param1[_loc3_ + 1]));
            _loc3_ += 2;
         }
         return findCentroidFromPoints(_loc2_);
      }
      
      public static function findCentroid(param1:Array) : Object
      {
         if(param1[0] is Point)
         {
            return findCentroidFromPoints(param1);
         }
         return findCentroidFromCoords(param1);
      }
      
      private static function findCentroidFromPoints(param1:Array) : Object
      {
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         var _loc6_:Number = 0;
         var _loc7_:Number = 1 / 3;
         var _loc8_:int = 0;
         while(_loc8_ < param1.length)
         {
            _loc9_ = _loc5_;
            _loc10_ = _loc6_;
            _loc11_ = Number(param1[_loc8_].x);
            _loc12_ = Number(param1[_loc8_].y);
            _loc13_ = _loc8_ + 1 < param1.length ? Number(param1[_loc8_ + 1].x) : Number(param1[0].x);
            _loc14_ = _loc8_ + 1 < param1.length ? Number(param1[_loc8_ + 1].y) : Number(param1[0].y);
            _loc15_ = _loc11_ - _loc9_;
            _loc16_ = _loc12_ - _loc10_;
            _loc17_ = _loc13_ - _loc9_;
            _loc18_ = _loc14_ - _loc10_;
            _loc19_ = _loc15_ * _loc18_ - _loc16_ * _loc17_;
            _loc20_ = 0.5 * _loc19_;
            _loc4_ += _loc20_;
            _loc2_ += _loc20_ * _loc7_ * (_loc9_ + _loc11_ + _loc13_);
            _loc3_ += _loc20_ * _loc7_ * (_loc10_ + _loc12_ + _loc14_);
            _loc8_++;
         }
         _loc2_ *= 1 / _loc4_;
         _loc3_ *= 1 / _loc4_;
         return {
            "centroid":new Point(_loc2_,_loc3_),
            "area":Math.abs(_loc4_)
         };
      }
   }
}

