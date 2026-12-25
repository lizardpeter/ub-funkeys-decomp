package com.arkadium.dominoes
{
   import flash.events.Event;
   
   public class MessageEvent extends Event
   {
      
      public var message:String;
      
      public function MessageEvent(type:String, $message:String = "", bubbles:Boolean = false, cancelable:Boolean = false)
      {
         this.message = $message;
         super(type,bubbles,cancelable);
      }
      
      override public function toString() : String
      {
         return formatToString("MessageEvent","type","bubbles","cancelable","eventPhase");
      }
      
      override public function clone() : Event
      {
         return new MessageEvent(type,this.message,bubbles,cancelable);
      }
   }
}

