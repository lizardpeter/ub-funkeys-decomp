package com.mockingbirdgames.events
{
   import com.mockingbirdgames.gestures.Gesture;
   import flash.events.Event;
   
   public class GestureEvent extends Event
   {
      
      public static const GESTURE:String = "gesture";
      
      public var gesture:Gesture;
      
      public function GestureEvent(param1:String, param2:Gesture)
      {
         super(param1);
         this.gesture = param2;
      }
      
      override public function toString() : String
      {
         return formatToString("GestureEvent","gesture");
      }
      
      override public function clone() : Event
      {
         return new GestureEvent(type,gesture);
      }
   }
}

