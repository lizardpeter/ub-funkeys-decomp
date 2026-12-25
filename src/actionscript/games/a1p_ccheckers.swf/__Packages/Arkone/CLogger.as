class Arkone.CLogger
{
   function CLogger()
   {
   }
   static function init(Void)
   {
   }
   static function trace(message)
   {
      var _loc1_ = new Date();
      message = _loc1_.getMonth() + 1 + "/" + _loc1_.getDate() + " " + _loc1_.getHours() + ":" + _loc1_.getMinutes() + ":" + _loc1_.getSeconds() + ":" + _loc1_.getMilliseconds() + "  " + message;
      trace(message);
   }
   static function debug(message)
   {
      message = "DEBUG:: " + message;
      Arkone.CLogger.trace(message);
   }
   static function info(message)
   {
      message = "INFO:: " + message;
      Arkone.CLogger.trace(message);
   }
   static function warning(message)
   {
      message = "WARNING:: " + message;
      Arkone.CLogger.trace(message);
   }
   static function error(message)
   {
      message = "ERROR:: " + message;
      Arkone.CLogger.trace(message);
   }
   static function fatal(message)
   {
      message = "FATAL:: " + message;
      Arkone.CLogger.trace(message);
   }
   static function toServer(message)
   {
      message = "SEND TO SERVER:: " + message;
      Arkone.CLogger.trace(message);
   }
   static function fromServer(message)
   {
      message = "RECIEVE FROM SERVER:: " + message;
      Arkone.CLogger.trace(message);
   }
}
