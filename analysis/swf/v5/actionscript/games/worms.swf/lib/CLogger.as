package lib
{
   import flash.events.StatusEvent;
   import flash.net.LocalConnection;
   
   public class CLogger
   {
      
      private static const DOMAIN:String = "ua.bodrichenko";
      
      private static const CHECK:String = ".161E714B6C1A76DE7B9865F88B32FCCE8FABA7B5.1";
      
      private static const TYPE:String = "app";
      
      private static const CONNECTION:String = "_FlashLogger";
      
      private static const SECURITY:String = "CDC309AF";
      
      public static var lcOut:LocalConnection = new LocalConnection();
      
      public static var isCreated:Boolean = false;
      
      public function CLogger()
      {
         super();
      }
      
      public static function trace(param1:String) : void
      {
         if(!isCreated)
         {
            lcOut.addEventListener(StatusEvent.STATUS,ignore);
            isCreated = true;
         }
         lcOut.send("_FlashLogger","writeLog","[  AS3  ] " + param1);
      }
      
      private static function ignore(param1:StatusEvent) : void
      {
      }
   }
}

