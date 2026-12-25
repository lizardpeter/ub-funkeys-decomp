class mummy_3d_match.common.EventManager extends mx.events.EventDispatcher
{
   function EventManager()
   {
      super();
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
