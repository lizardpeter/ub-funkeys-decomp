class Trace
{
   static var lcOut = new LocalConnection();
   function Trace()
   {
   }
   static function info($message)
   {
      out("[ info ]  " + $message);
   }
   static function wrapper($message)
   {
      out("[ wrapper ]  " + $message);
   }
   static function toWrapper($message)
   {
      out("[ to wrapper ]  " + $message);
   }
   static function error($message)
   {
      out("[ error ]  " + $message);
   }
   static function out($message)
   {
      lcOut.send("_FlashLogger","writeLog",$message.toString());
   }
}
