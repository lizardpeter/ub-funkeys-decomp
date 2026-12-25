class whackmouse.EventBroadcaster extends _arkadium_eek.EventManager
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
         _cInstance = new whackmouse.EventBroadcaster();
      }
      return _cInstance;
   }
   function EventBroadcasterRESET()
   {
      trace("delete EventBroadcaster");
      delete _cInstance;
   }
}
