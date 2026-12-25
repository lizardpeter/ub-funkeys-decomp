package com.arkadium.dominoes
{
   import flash.events.Event;
   
   public class ObjectEvent extends Event
   {
      
      public var obj:Object;
      
      public function ObjectEvent(type:String, $obj:Object = null, bubbles:Boolean = false, cancelable:Boolean = false)
      {
         this.obj = $obj;
         super(type,bubbles,cancelable);
      }
      
      override public function toString() : String
      {
         return formatToString("ObjectEvent","type","bubbles","cancelable","eventPhase");
      }
      
      override public function clone() : Event
      {
         return new ObjectEvent(type,this.obj,bubbles,cancelable);
      }
   }
}

