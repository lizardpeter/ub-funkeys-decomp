package
{
   import flash.events.Event;
   
   public class GameEvent extends Event
   {
      
      public static var GAME_OVER:String = "game_over";
      
      public static var GAME_START:String = "game_start";
      
      public static var SHOW_HELP:String = "show_help";
      
      public static var PAUSE:String = "pause";
      
      public static var MP_MESSAGE_SEND:String = "mp_message_send";
      
      public static var MP_MESSAGE_RECIEVE:String = "mp_message_recieve";
      
      public static var CHAT_MESSAGE_RECIEVE:String = "chat_message_recieve";
      
      public static var GAME_PLUGIN:String = "game_plugin";
      
      public static var GAME_DATA:String = "game_data";
      
      public static var SAVE_JPEG:String = "save_jpeg";
      
      public static var CHAT_PLACE:String = "chat_place";
      
      protected var _obj:Object;
      
      public function GameEvent(type:String, obj:Object = null)
      {
         super(type,true,true);
         this._obj = obj;
      }
      
      public function get obj() : Object
      {
         return this._obj;
      }
      
      override public function toString() : String
      {
         return formatToString("GameEvent","type","bubbles","cancelable","eventPhase");
      }
      
      override public function clone() : Event
      {
         return new GameEvent(type,this._obj);
      }
      
      public function set obj(value:Object) : void
      {
         this._obj = value;
      }
   }
}

