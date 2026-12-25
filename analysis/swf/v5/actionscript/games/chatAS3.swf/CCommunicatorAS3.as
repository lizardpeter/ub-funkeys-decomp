package
{
   import flash.events.*;
   import flash.external.*;
   import flash.net.*;
   import flash.utils.ByteArray;
   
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
      
      public function sendLeaveRadica() : void
      {
         var _loc1_:String = "<leaveradica />";
         sendMsgToAS2Screen(_loc1_);
      }
      
      public function getConnectedFunkey() : void
      {
         var _loc1_:String = "<getconnectedfunkey />";
         sendMsgToAS2Screen(_loc1_);
      }
      
      public function callMethodAS3() : void
      {
         commandFromAS2(preMsg);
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
      
      public function sendGameOver(param1:Number, param2:String) : void
      {
         var _loc3_:String = "<setcurrentid id=\"0\" bmd=\"" + param2 + "\" score=\"" + param1 + "\" />";
         sendMsgToAS2Screen(_loc3_);
      }
      
      public function getMessage(param1:int, param2:String) : void
      {
         var _loc3_:String = "<getmessage cnt=\"" + param1 + "\" messid=\"" + param2 + "\" />";
         sendMsgToAS2Screen(_loc3_);
      }
      
      private function commandFromAS2(param1:String) : void
      {
         var _loc2_:XML = new XML(unescape(param1));
         var _loc3_:XML = _loc2_.children()[0];
         var _loc4_:String = _loc3_.name().toString();
         switch(_loc4_)
         {
            case "setid":
               mainAS3.setId(_loc3_.@id);
               break;
            case "static":
               mainAS3.setStaticData(_loc3_);
               break;
            case "message":
               mainAS3.MsgMng.setMessage(_loc3_);
               break;
            case "leaveradica":
               mainAS3.showLeaveRadica();
               break;
            default:
               mainAS3.gameTransit(_loc3_);
         }
      }
      
      public function sendSnapShot(param1:int, param2:String) : void
      {
         var _loc3_:String = "<snapshot piecen=\"" + param1 + "\" str=\"" + param2 + "\" />";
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
               CLogger.trace("LocalConnection.send() failed " + param1.code);
         }
      }
      
      public function sendMPMessage(param1:XML) : void
      {
         var _loc2_:XML = <mp />;
         _loc2_.appendChild(param1);
         var _loc3_:String = _loc2_.toString();
         sendMsgToAS2Screen(_loc3_);
      }
      
      private function sendViaLC(param1:String, param2:String, param3:String) : void
      {
         var _loc4_:int = 40000;
         param3 = escape(param3);
         lc_out.send(param1,"getReady");
         var _loc5_:int = Math.ceil(param3.length / _loc4_);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            lc_out.send(param1,"transferData",param3.substr(_loc4_ * _loc6_,_loc4_));
            _loc6_++;
         }
         lc_out.send(param1,"callMethodAS2",param2);
      }
      
      public function getVolume() : void
      {
         var _loc1_:String = "<getvolume />";
         sendMsgToAS2Screen(_loc1_);
      }
      
      private function getData(param1:String, ... rest) : void
      {
         dataParsing(param1,rest);
      }
      
      public function sendLeaveGame() : void
      {
         var _loc1_:String = "<leavegame />";
         sendMsgToAS2Screen(_loc1_);
      }
      
      public function sendPlayAgain() : void
      {
         var _loc1_:String = "<playagain />";
         sendMsgToAS2Screen(_loc1_);
      }
      
      private function dataParsing(param1:String, param2:Array = null) : void
      {
         switch(param1)
         {
            case "save_jpeg":
               mainAS3.dispatchEvent(new GameEvent(GameEvent.SAVE_JPEG,param2[0]));
               return;
            default:
               var _loc3_:String = unescape(param2[1]);
               commandFromAS2(_loc3_);
               return;
         }
      }
      
      public function sendChatMessage(param1:String) : void
      {
         var _loc2_:XML = <chat />;
         _loc2_.@str = param1;
         var _loc3_:String = _loc2_.toXMLString();
         sendMsgToAS2Screen(_loc3_);
      }
      
      public function getUGSettings() : void
      {
         var _loc1_:String = "<getugsettings/>";
         sendMsgToAS2Screen(_loc1_);
      }
      
      public function sendUGFinished(param1:XML) : void
      {
         var _loc2_:XML = <ugfinish/>;
         _loc2_.appendChild(param1);
         sendMsgToAS2Screen(_loc2_.toString());
      }
      
      public function getStaticData() : void
      {
         var _loc1_:String = "<getstaticdata/>";
         sendMsgToAS2Screen(_loc1_);
      }
      
      public function sendGameStart(param1:String) : void
      {
         var _loc2_:String = "<gamestart cursor=\"" + param1 + "\" />";
         CLogger.trace("COMM AS3 sendGameStart " + _loc2_);
         sendMsgToAS2Screen(_loc2_);
      }
      
      public function getGameData() : void
      {
         var _loc1_:String = "<getgamedata/>";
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
      
      public function sendSaveImage(param1:ByteArray) : void
      {
         ExternalInterface.call("save_image",param1);
      }
      
      public function sendUGSave(param1:XML) : void
      {
         var _loc2_:XML = <ugsave/>;
         _loc2_.appendChild(param1);
         sendMsgToAS2Screen(_loc2_.toString());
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
      
      public function getGameMode() : void
      {
         var _loc1_:String = "<getgamemode />";
         sendMsgToAS2Screen(_loc1_);
      }
   }
}

