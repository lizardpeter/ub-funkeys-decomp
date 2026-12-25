package com.mockingbirdgames.events
{
   import flash.events.Event;
   
   public class LogicEvent extends Event
   {
      
      public static const PRE_LOGIC:String = "preLogic";
      
      public static const LOGIC:String = "logic";
      
      public static const POST_LOGIC:String = "postLogic";
      
      public var deltaTime:Number;
      
      public function LogicEvent(param1:String, param2:Number)
      {
         super(param1);
         this.deltaTime = param2;
      }
      
      override public function clone() : Event
      {
         return new LogicEvent(type,deltaTime);
      }
      
      override public function toString() : String
      {
         return formatToString("LogicEvent","type","deltaTime");
      }
   }
}

