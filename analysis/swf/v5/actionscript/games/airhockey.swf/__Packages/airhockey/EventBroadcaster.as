class airhockey.EventBroadcaster extends arkadium.EventManager
{
   static var _cInstance = null;
   function EventBroadcaster()
   {
      super();
   }
   static function getInstance()
   {
      if(!_cInstance)
      {
         _cInstance = new airhockey.EventBroadcaster();
      }
      return _cInstance;
   }
}
