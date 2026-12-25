package
{
   import flash.events.StatusEvent;
   import flash.external.ExternalInterface;
   import flash.net.LocalConnection;
   
   public class CCommunicatorAS3
   {
      
      private var lc_out:LocalConnection;
      
      private var preMsg:String;
      
      private var mainAS3:MainAS3;
      
      private var lc_in:LocalConnection;
      
      public function CCommunicatorAS3(param1:MainAS3)
      {
         super();
         mainAS3 = param1;
         init();
      }
      
      private function commandFromAS2(param1:String) : void
      {
         var _loc2_:XML = null;
         var _loc3_:XML = null;
         var _loc4_:String = null;
         _loc2_ = new XML(param1);
         _loc3_ = new XML(unescape(_loc2_.@xml));
         _loc4_ = _loc3_.name().toString();
         CLogger.trace("commandFromAS2 " + _loc4_ + "  " + _loc2_.@xml);
         switch(_loc4_)
         {
            case "setid":
               mainAS3.setId(_loc3_.@id);
               break;
            case "game":
               mainAS3.gameSetData(_loc3_);
               break;
            case "static":
               mainAS3.setStaticData(_loc3_);
               break;
            case "message":
               mainAS3.MsgMng.setMessage(_loc3_);
               break;
            default:
               mainAS3.gameTransit(_loc3_);
         }
      }
      
      public function sendGameOver(param1:Number, param2:String) : void
      {
         var _loc3_:String = null;
         _loc3_ = "<setcurrentid id=\"0\" bmd=\"" + param2 + "\" score=\"" + param1 + "\" />";
         sendMsgToAS2Screen(_loc3_);
      }
      
      public function getMessage(param1:int, param2:String) : void
      {
         var _loc3_:String = null;
         _loc3_ = "<getmessage cnt=\"" + param1 + "\" messid=\"" + param2 + "\" />";
         sendMsgToAS2Screen(_loc3_);
      }
      
      public function sendSnapShot(param1:int, param2:String) : void
      {
         var _loc3_:String = null;
         _loc3_ = "<snapshot piecen=\"" + param1 + "\" str=\"" + param2 + "\" />";
         sendMsgToAS2Screen(_loc3_);
      }
      
      private function init() : void
      {
         addReciever();
         createLC();
      }
      
      private function sendMsgToAS2Screen(param1:String) : void
      {
         sendViaLC("channelAS2recieve","onRecieve",param1);
      }
      
      private function onSendStatus(param1:StatusEvent) : void
      {
         switch(param1.level)
         {
            case "status":
               break;
            case "error":
               CLogger.trace("LocalConnection.send() failed");
         }
      }
      
      private function sendViaLC(param1:String, param2:String, param3:String) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         _loc4_ = 40000;
         param3 = escape(param3);
         lc_out.send(param1,"getReady");
         _loc5_ = Math.ceil(param3.length / _loc4_);
         CLogger.trace("SEND MES: parts " + _loc5_);
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            lc_out.send(param1,"transferData",param3.substr(_loc4_ * _loc6_,_loc4_));
            _loc6_++;
         }
         lc_out.send(param1,"callMethod",param2);
      }
      
      public function getVolume() : void
      {
         var _loc1_:String = null;
         _loc1_ = "<getvolume />";
         sendMsgToAS2Screen(_loc1_);
      }
      
      private function getData(param1:String, ... rest) : void
      {
         CLogger.trace("Comm: getData " + param1);
         dataParsing(param1,rest);
      }
      
      public function sendLeaveGame() : void
      {
         var _loc1_:String = null;
         _loc1_ = "<leavegame />";
         sendMsgToAS2Screen(_loc1_);
      }
      
      public function getGameId() : void
      {
         var _loc1_:String = null;
         _loc1_ = "<getgameid />";
         sendMsgToAS2Screen(_loc1_);
      }
      
      private function dataParsing(param1:String, param2:Array = null) : void
      {
         var _loc3_:String = null;
         _loc3_ = unescape(param2[1]);
         commandFromAS2(_loc3_);
      }
      
      public function getStaticData() : void
      {
         var _loc1_:String = null;
         _loc1_ = "<getstaticdata/>";
         sendMsgToAS2Screen(_loc1_);
      }
      
      public function sendGameStart(param1:String) : void
      {
         var _loc2_:String = null;
         _loc2_ = "<gamestart cursor=\"" + param1 + "\" />";
         sendMsgToAS2Screen(_loc2_);
      }
      
      public function getGameData() : void
      {
         var _loc1_:String = null;
         _loc1_ = "<getgamedata/>";
         sendMsgToAS2Screen(_loc1_);
      }
      
      public function getReady() : void
      {
         preMsg = "";
      }
      
      public function transferData(param1:String) : void
      {
         preMsg += param1;
      }
      
      public function callMethod() : void
      {
         var _loc1_:String = null;
         _loc1_ = unescape(preMsg);
         commandFromAS2(_loc1_);
      }
      
      private function addReciever() : void
      {
         try
         {
            ExternalInterface.addCallback("WrapperCall",getData);
         }
         catch(sError:SecurityError)
         {
            CLogger.trace("Comm: A SecurityError occurred: " + sError.message);
         }
         catch(error:Error)
         {
            CLogger.trace("Comm: An Error occurred: " + error.message);
         }
      }
      
      public function sendScreenLoaded() : void
      {
         ExternalInterface.call("as3_loaded");
      }
      
      private function createLC() : void
      {
         lc_in = new LocalConnection();
         lc_out = new LocalConnection();
         lc_in.client = this;
         try
         {
            lc_in.connect("channelAS2send");
         }
         catch(error:ArgumentError)
         {
            CLogger.trace("Can\'t connect...the connection name is already being used by another SWF");
         }
         lc_out.addEventListener(StatusEvent.STATUS,onSendStatus);
      }
   }
}

