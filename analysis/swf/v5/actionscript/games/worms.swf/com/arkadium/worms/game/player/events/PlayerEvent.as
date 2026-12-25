package com.arkadium.worms.game.player.events
{
   import flash.events.Event;
   
   public class PlayerEvent extends Event
   {
      
      public static var PRE_PUSH_BULLET:String = "pre_push_bullet";
      
      public static var PUSH_BULLET:String = "push_bullet";
      
      public static var START_SELECT_PREY:String = "START_SELECT_PREY";
      
      public static var MENU_OPEN:String = "menu_open";
      
      public static var EXPLOSION:String = "explosion";
      
      public static var STOP_DRAW_PATH:String = "STOP_DRAW_PATH";
      
      private var _data:Object;
      
      public function PlayerEvent(param1:String, param2:Object)
      {
         super(param1,bubbles,cancelable);
         _data = param2;
      }
      
      public function set data(param1:Object) : void
      {
         _data = param1;
      }
      
      public function get data() : Object
      {
         return _data;
      }
      
      override public function toString() : String
      {
         return formatToString("PlayerEvent","type","bubbles","cancelable","eventPhase");
      }
      
      override public function clone() : Event
      {
         return new PlayerEvent(type,_data);
      }
   }
}

