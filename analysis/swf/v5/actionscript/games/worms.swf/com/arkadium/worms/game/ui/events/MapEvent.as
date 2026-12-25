package com.arkadium.worms.game.ui.events
{
   import flash.events.Event;
   
   public class MapEvent extends Event
   {
      
      public static var MINI_MAP_CHANGE:String = "mini_map_change";
      
      private var _x:Number;
      
      private var _data:Object;
      
      private var _y:Number;
      
      public function MapEvent(param1:String, param2:Number = 0, param3:Number = 0, param4:Object = null)
      {
         _x = param2;
         _y = param3;
         _data = param4;
         super(param1,false,false);
      }
      
      public function set y(param1:Number) : void
      {
         _y = param1;
      }
      
      public function get y() : Number
      {
         return _y;
      }
      
      public function get data() : Object
      {
         return _data;
      }
      
      override public function toString() : String
      {
         return formatToString("MapEvent","x","y","data");
      }
      
      public function set x(param1:Number) : void
      {
         _x = param1;
      }
      
      public function get x() : Number
      {
         return _x;
      }
      
      public function set data(param1:Object) : void
      {
         _data = param1;
      }
      
      override public function clone() : Event
      {
         return new MapEvent(type,_x,_y,_data);
      }
   }
}

