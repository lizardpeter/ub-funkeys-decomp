class Trace
{
   static var lcOut = new LocalConnection();
   function Trace()
   {
   }
   static function info($message)
   {
      Trace.out("[ info ]  " + $message);
   }
   static function wrapper($message)
   {
      Trace.out("[ wrapper ]  " + $message);
   }
   static function toWrapper($message)
   {
      Trace.out("[ to wrapper ]  " + $message);
   }
   static function error($message)
   {
      Trace.out("[ error ]  " + $message);
   }
   static function out($message)
   {
      Trace.lcOut.send("_FlashLogger", "writeLog", $message.toString());
   }
}
