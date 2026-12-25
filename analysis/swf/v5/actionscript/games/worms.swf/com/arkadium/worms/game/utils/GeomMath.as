package com.arkadium.worms.game.utils
{
   import flash.display.DisplayObject;
   import flash.geom.Point;
   
   public class GeomMath
   {
      
      public static var PI:Number = Math.PI;
      
      public static var DEGREE:Number = 180 / PI;
      
      public static var RADIAN:Number = PI / 180;
      
      public function GeomMath()
      {
         super();
      }
      
      public static function perpendicular(param1:Point, param2:Point, param3:Point) : Point
      {
         var _loc4_:Number = param2.x - param1.x;
         var _loc5_:Number = param2.y - param1.y;
         var _loc6_:Point = new Point(param3.x - _loc5_,param3.y + _loc4_);
         var _loc7_:Number = _loc6_.x - param3.x;
         var _loc8_:Number = _loc6_.y - param3.y;
         var _loc9_:Number = ((param3.x - param1.x) * _loc5_ - (param3.y - param1.y) * _loc4_) / (_loc8_ * _loc4_ - _loc7_ * _loc5_);
         return new Point(_loc7_ * _loc9_ + param3.x,_loc8_ * _loc9_ + param3.y);
      }
      
      public static function isSegmentPoint(param1:Point, param2:Point, param3:Point) : Boolean
      {
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc4_:Number = Point.distance(param1,param2);
         var _loc5_:Number = Point.distance(param3,param1);
         var _loc6_:Number = Point.distance(param3,param2);
         if(param2.x - param1.x != 0)
         {
            _loc7_ = (param2.y - param1.y) / (param2.x - param1.x);
            _loc8_ = param2.y - _loc7_ * param2.x;
            if(param3.y.toFixed(5) == (_loc7_ * param3.x + _loc8_).toFixed(5))
            {
               if(_loc4_.toFixed(5) == (_loc5_ + _loc6_).toFixed(5))
               {
                  return true;
               }
               return false;
            }
            return false;
         }
         if(param1.x.toFixed(5) == param3.x.toFixed(5))
         {
            if(_loc4_.toFixed(5) == (_loc5_ + _loc6_).toFixed(5))
            {
               return true;
            }
            return false;
         }
         return false;
      }
      
      public static function getDistance(param1:DisplayObject, param2:DisplayObject) : Number
      {
         var _loc3_:Number = param1.x - param2.x;
         var _loc4_:Number = param1.y - param2.y;
         return Math.sqrt(_loc3_ * _loc3_ + _loc4_ * _loc4_);
      }
      
      public static function crossCircle(param1:Point, param2:Number, param3:Point, param4:Point) : Object
      {
         var _loc5_:Point = new Point(param3.x - param1.x,param3.y - param1.y);
         var _loc6_:Point = new Point(param4.x - param1.x,param4.y - param1.y);
         var _loc7_:Number = _loc6_.y - _loc5_.y;
         var _loc8_:Number = _loc5_.x - _loc6_.x;
         var _loc9_:Number = -(_loc7_ * _loc5_.x + _loc8_ * _loc5_.y);
         var _loc10_:Number = Math.floor(Math.abs(_loc9_) / Math.pow(_loc7_ * _loc7_ + _loc8_ * _loc8_,0.5));
         var _loc11_:Number = -_loc7_ * _loc9_ / (_loc7_ * _loc7_ + _loc8_ * _loc8_);
         var _loc12_:Number = -_loc8_ * _loc9_ / (_loc7_ * _loc7_ + _loc8_ * _loc8_);
         var _loc13_:Number = Math.pow(param2 * param2 - _loc9_ * _loc9_ / (_loc7_ * _loc7_ + _loc8_ * _loc8_),0.5);
         var _loc14_:Number = Math.pow(_loc13_ * _loc13_ / (_loc7_ * _loc7_ + _loc8_ * _loc8_),0.5);
         var _loc15_:Number = _loc11_ + _loc8_ * _loc14_;
         var _loc16_:Number = _loc12_ - _loc7_ * _loc14_;
         var _loc17_:Number = _loc11_ - _loc8_ * _loc14_;
         var _loc18_:Number = _loc12_ + _loc7_ * _loc14_;
         var _loc19_:Point = new Point(_loc15_ + param1.x,_loc16_ + param1.y);
         var _loc20_:Point = new Point(_loc17_ + param1.x,_loc18_ + param1.y);
         var _loc21_:Array = [];
         if(isSegmentPoint(param3,param4,_loc19_))
         {
            _loc21_.push(_loc19_);
         }
         if(isSegmentPoint(param3,param4,_loc20_))
         {
            _loc21_.push(_loc20_);
         }
         return {
            "solve":_loc21_.length,
            "point":_loc21_
         };
      }
   }
}

