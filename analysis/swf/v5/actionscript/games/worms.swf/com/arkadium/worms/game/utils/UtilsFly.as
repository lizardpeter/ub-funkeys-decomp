package com.arkadium.worms.game.utils
{
   import flash.geom.Point;
   
   public class UtilsFly
   {
      
      private static var _nMirrowAngle:Number;
      
      private static var _nS:Number;
      
      private static var secondP:Point;
      
      private static var _aPoints:Array;
      
      private static var _power1:Number;
      
      private static var _power2:Number;
      
      private static var startP:Point;
      
      private static var _nTime:Number;
      
      private static var _nAngle:Number = Math.PI / 4;
      
      public function UtilsFly()
      {
         super();
      }
      
      public static function get nAngle() : Number
      {
         return (_nAngle % (2 * Math.PI) + 2 * Math.PI) % (2 * Math.PI);
      }
      
      public static function get power1() : Number
      {
         return _power1;
      }
      
      public static function get power2() : Number
      {
         return _power2;
      }
      
      public static function get startPoint() : Point
      {
         return startP;
      }
      
      private static function trajectoryPoints(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number) : Array
      {
         var _loc6_:Number = 0;
         var _loc7_:Number = 0;
         var _loc8_:Array = [];
         var _loc9_:Number = 0;
         while(_loc9_ < param5)
         {
            _loc7_ = param1 + param3 * _loc9_ * Math.cos(param4);
            _loc6_ = param2 - param3 * _loc9_ * Math.sin(param4) + 10 * _loc9_ * _loc9_ / 2;
            _loc8_.push(new Point(_loc7_,_loc6_));
            _loc9_++;
         }
         _loc7_ = param1 + param3 * param5 * Math.cos(param4);
         _loc6_ = param2 - param3 * param5 * Math.sin(param4) + 10 * param5 * param5 / 2;
         _loc8_.push(new Point(_loc7_,_loc6_));
         return _loc8_;
      }
      
      public static function get time() : Number
      {
         return _nTime;
      }
      
      public static function get nMirrowAngle() : Number
      {
         return (_nMirrowAngle % (2 * Math.PI) + 2 * Math.PI) % (2 * Math.PI);
      }
      
      public static function calcDistance(param1:Point, param2:Point) : Number
      {
         return Math.pow(Math.pow(param1.x - param2.x,2) + Math.pow(param1.y - param2.y,2),0.5);
      }
      
      public static function get aPoints() : Array
      {
         return _aPoints;
      }
      
      public static function get endPoint() : Point
      {
         return secondP;
      }
      
      public static function calcTrajectory(param1:Point, param2:Point) : void
      {
         var _loc3_:Number = NaN;
         _nS = param2.x - param1.x;
         _loc3_ = param1.y - param2.y;
         startP = param1;
         secondP = param2;
         if(param1.y >= param2.y)
         {
            _nS *= -1;
            _loc3_ *= -1;
            startP = param2;
            secondP = param1;
         }
         if(_nS < 0)
         {
            _nAngle = 3 * Math.PI / 4;
         }
         else
         {
            _nAngle = Math.PI / 4;
         }
         var _loc4_:Number = 2 * (_loc3_ * Math.tan(_nAngle) - _nS) / -(10 / Math.tan(_nAngle));
         _nTime = Math.pow(_loc4_,0.5);
         _power1 = _nS / (_nTime * Math.cos(_nAngle));
         var _loc5_:Number = (-_loc3_ + 10 * _nTime * _nTime / 2) / -_nS;
         _nMirrowAngle = Math.atan(_loc5_);
         _power2 = -_nS / (_nTime * Math.cos(_nMirrowAngle));
         if(_power2 < 0)
         {
            _power2 *= -1;
            _nMirrowAngle = Math.PI + _nMirrowAngle;
         }
         _aPoints = trajectoryPoints(startP.x,startP.y,_power1,_nAngle,_nTime);
      }
      
      public static function get nS() : Number
      {
         return _nS;
      }
   }
}

