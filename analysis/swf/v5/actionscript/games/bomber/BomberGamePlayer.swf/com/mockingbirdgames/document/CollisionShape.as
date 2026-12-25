package com.mockingbirdgames.document
{
   public class CollisionShape implements IReadWriteXml
   {
      
      public static const CIRCLE:String = "circle";
      
      public static const OBB:String = "obb";
      
      public static const POLY:String = "poly";
      
      public var type:String = "";
      
      private var _coords:Array = [];
      
      public function CollisionShape()
      {
         super();
      }
      
      public static function createRectangle(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number = 0) : CollisionShape
      {
         var _loc6_:CollisionShape = new CollisionShape();
         _loc6_.type = CollisionShape.OBB;
         _loc6_.coords.push(param1,param2,param3,param4,param5);
         return _loc6_;
      }
      
      public static function createPoly(... rest) : CollisionShape
      {
         var _loc2_:CollisionShape = new CollisionShape();
         _loc2_.type = CollisionShape.POLY;
         _loc2_.coords = rest.splice();
         return _loc2_;
      }
      
      public static function createCircle(param1:Number, param2:Number, param3:Number) : CollisionShape
      {
         var _loc4_:CollisionShape = new CollisionShape();
         _loc4_.type = CollisionShape.CIRCLE;
         _loc4_.coords.push(param1,param2,param3);
         return _loc4_;
      }
      
      public function writeToXml(param1:XML) : void
      {
         if(type)
         {
            param1.@type = type;
         }
         if(coords.length > 0)
         {
            param1.@coords = coords.join(" ");
         }
      }
      
      public function readFromXml(param1:XML) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         if("@type" in param1)
         {
            type = param1.@type[0];
         }
         if("@coords" in param1)
         {
            _loc2_ = param1.@coords[0].toString().split(" ");
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               coords.push(Number(_loc2_[_loc3_]));
               _loc3_++;
            }
         }
      }
      
      public function set coords(param1:Array) : void
      {
         _coords = param1;
      }
      
      public function get coords() : Array
      {
         return _coords;
      }
   }
}

