class whackmouse.EventBroadcaster extends _arkadium_eek.EventManager
{
   static var _cInstance = null;
   function EventBroadcaster()
   {
      super();
   }
   static function getInstance()
   {
      if(!whackmouse.EventBroadcaster._cInstance)
      {
         whackmouse.EventBroadcaster._cInstance = new whackmouse.EventBroadcaster();
      }
      return whackmouse.EventBroadcaster._cInstance;
   }
   function EventBroadcasterRESET()
   {
      trace("delete EventBroadcaster");
      delete whackmouse.EventBroadcaster._cInstance;
   }
}
