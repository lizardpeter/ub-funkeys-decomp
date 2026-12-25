class arkadium.EventManager extends mx.events.EventDispatcher
{
   static var _cInstance = null;
   function EventManager()
   {
      super();
   }
   static function getInstance()
   {
      if(!arkadium.EventManager._cInstance)
      {
         arkadium.EventManager._cInstance = new arkadium.EventManager();
      }
      return arkadium.EventManager._cInstance;
   }
   function broadcastMessage(sEventName, oSender, oData)
   {
      var _loc2_ = new Object();
      _loc2_.type = sEventName;
      _loc2_.target = oSender;
      _loc2_.data = oData;
      super.dispatchEvent(_loc2_);
   }
}
