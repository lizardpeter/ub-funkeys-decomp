package com.arkadium.worms.game.player.events
{
   import flash.events.Event;
   
   public class MenuEvent extends Event
   {
      
      public static var WEAPON_SELECTED:String = "weapon_selected";
      
      public static var CLOSE:String = "close";
      
      private var _weapon:int;
      
      public function MenuEvent(param1:String, param2:int = 0)
      {
         super(param1);
         _weapon = param2;
      }
      
      override public function toString() : String
      {
         return formatToString("MenuEvent","type","weapon","eventPhase");
      }
      
      public function set weapon(param1:int) : void
      {
         _weapon = param1;
      }
      
      public function get weapon() : int
      {
         return _weapon;
      }
      
      override public function clone() : Event
      {
         return new MenuEvent(type,_weapon);
      }
   }
}

