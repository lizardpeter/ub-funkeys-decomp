package com.arkadium.worms.common
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class EventManager extends EventDispatcher
   {
      
      private static var _cInstance:EventManager;
      
      public function EventManager()
      {
         super();
      }
      
      public static function getInstance() : EventManager
      {
         if(_cInstance == null)
         {
            _cInstance = new EventManager();
         }
         return _cInstance;
      }
      
      override public function dispatchEvent(param1:Event) : Boolean
      {
         return super.dispatchEvent(param1);
      }
   }
}

