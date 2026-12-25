package com.mockingbirdgames.events
{
   import com.mockingbirdgames.views.InstanceView;
   import flash.events.Event;
   
   public class InstanceEvent extends Event
   {
      
      public static const CREATED:String = "instanceCreated";
      
      public static const DESTROYED:String = "instanceDestroyed";
      
      public static const COLLECTED:String = "instanceCollected";
      
      public static const KILLED:String = "instanceKilled";
      
      public var targetInstance:InstanceView;
      
      public function InstanceEvent(param1:String, param2:InstanceView)
      {
         super(param1,false,true);
         this.targetInstance = param2;
      }
      
      override public function toString() : String
      {
         return formatToString("InstanceEvent","type","targetInstance");
      }
      
      override public function clone() : Event
      {
         return new InstanceEvent(type,targetInstance);
      }
   }
}

