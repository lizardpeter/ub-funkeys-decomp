class airhockey.EventBroadcaster extends arkadium.EventManager
{
   static var _cInstance = null;
   function EventBroadcaster()
   {
      super();
   }
   static function getInstance()
   {
      if(!airhockey.EventBroadcaster._cInstance)
      {
         airhockey.EventBroadcaster._cInstance = new airhockey.EventBroadcaster();
      }
      return airhockey.EventBroadcaster._cInstance;
   }
}
