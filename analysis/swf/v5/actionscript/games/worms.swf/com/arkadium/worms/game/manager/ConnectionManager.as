package com.arkadium.worms.game.manager
{
   import flash.events.EventDispatcher;
   
   public class ConnectionManager extends EventDispatcher
   {
      
      private static var _instance:ConnectionManager;
      
      public function ConnectionManager()
      {
         super();
         if(_instance)
         {
            throw Error(" Please use ConnectionManager.getInstance() instead of new ConnectionManager");
         }
      }
      
      public static function getInstance() : ConnectionManager
      {
         if(!_instance)
         {
            _instance = new ConnectionManager();
         }
         return _instance;
      }
   }
}

