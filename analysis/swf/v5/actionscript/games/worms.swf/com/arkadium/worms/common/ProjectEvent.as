package com.arkadium.worms.common
{
   import flash.events.Event;
   
   public class ProjectEvent extends Event
   {
      
      public static const SOME_EVENT:String = "ProjectEvent.onSomeEvent";
      
      public static const DRAW_PATH:String = "DRAW_PATH";
      
      public var _oMessage:Object;
      
      public function ProjectEvent(param1:String, param2:Object = null)
      {
         super(param1,true,true);
         this._oMessage = param2;
      }
      
      override public function toString() : String
      {
         return "[Event ProjectEvent]";
      }
      
      override public function clone() : Event
      {
         return new ProjectEvent(this.type,this._oMessage);
      }
   }
}

