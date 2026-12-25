package com.mockingbirdgames.events
{
   import com.mockingbirdgames.document.ObjectInstance;
   import com.mockingbirdgames.views.InstanceView;
   import flash.events.Event;
   
   public class GameWindowEvent extends Event
   {
      
      public static const OBJECT_INSTANCE_CLICKED:String = "objectInstanceClicked";
      
      public var instanceView:InstanceView;
      
      public var objectInstance:ObjectInstance;
      
      public function GameWindowEvent(param1:String, param2:ObjectInstance, param3:InstanceView)
      {
         super(param1);
         this.objectInstance = param2;
         this.instanceView = param3;
      }
      
      override public function clone() : Event
      {
         return new GameWindowEvent(type,objectInstance,instanceView);
      }
   }
}

