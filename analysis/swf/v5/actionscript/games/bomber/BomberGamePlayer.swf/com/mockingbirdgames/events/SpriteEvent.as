package com.mockingbirdgames.events
{
   import flash.events.Event;
   
   public class SpriteEvent extends Event
   {
      
      public static const ANIMATION_LOOPED:String = "animationLooped";
      
      public function SpriteEvent(param1:String)
      {
         super(param1);
      }
      
      override public function toString() : String
      {
         return formatToString("SpriteEvent","type");
      }
      
      override public function clone() : Event
      {
         return new SpriteEvent(type);
      }
   }
}

