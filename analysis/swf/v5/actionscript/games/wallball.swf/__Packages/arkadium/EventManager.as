class arkadium.EventManager extends mx.events.EventDispatcher
{
   static var _cInstance = null;
   function EventManager()
   {
      super();
   }
   static function getInstance()
   {
      if(!_cInstance)
      {
         _cInstance = new arkadium.EventManager();
      }
      return _cInstance;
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
