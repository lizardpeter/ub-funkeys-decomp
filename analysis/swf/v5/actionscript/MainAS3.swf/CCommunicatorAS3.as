package
{
   import flash.events.StatusEvent;
   import flash.external.ExternalInterface;
   import flash.net.LocalConnection;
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
         this.mainAS3 = param1;
         this.init();
      }
      
      public function sendLeaveRadica() : void
      {
         var _loc1_:String = "<leaveradica />";
         this.sendMsgToAS2Screen(_loc1_);
      }
      
      public function getConnectedFunkey() : void
      {
         var _loc1_:String = "<getconnectedfunkey />";
         this.sendMsgToAS2Screen(_loc1_);
      }
      
      public function callMethodAS3() : void
      {
         this.commandFromAS2(this.preMsg);
      }
      
      private function createLC() : void
      {
         this.lc_in = new LocalConnection();
         this.lc_out = new LocalConnection();
         this.lc_in.client = this;
         try
         {
            this.lc_in.connect("channelAS2send");
         }
         catch(error:ArgumentError)
         {
            CLogger.trace("Can\'t connect...the connection name is already being used by another SWF");
         }
         this.lc_out.addEventListener(StatusEvent.STATUS,this.onSendStatus);
      }
      
      public function sendGameOver(param1:Number, param2:String) : void
      {
         var _loc3_:String = "<setcurrentid id=\"0\" bmd=\"" + param2 + "\" score=\"" + param1 + "\" />";
         this.sendMsgToAS2Screen(_loc3_);
      }
      
      public function getMessage(param1:int, param2:String) : void
      {
         var _loc3_:String = "<getmessage cnt=\"" + param1 + "\" messid=\"" + param2 + "\" />";
         this.sendMsgToAS2Screen(_loc3_);
      }
      
      private function commandFromAS2(param1:String) : void
      {
         var _loc2_:XML = new XML(unescape(param1));
         var _loc3_:XML = _loc2_.children()[0];
         var _loc4_:String = _loc3_.name().toString();
         switch(_loc4_)
         {
            case "setid":
               this.mainAS3.setId(_loc3_.@id);
               break;
            case "static":
               this.mainAS3.setStaticData(_loc3_);
               break;
            case "message":
               this.mainAS3.MsgMng.setMessage(_loc3_);
               break;
            case "leaveradica":
               this.mainAS3.showLeaveRadica();
               break;
            default:
               this.mainAS3.gameTransit(_loc3_);
         }
      }
      
      public function sendSnapShot(param1:int, param2:String) : void
      {
         var _loc3_:String = "<snapshot piecen=\"" + param1 + "\" str=\"" + param2 + "\" />";
         this.sendMsgToAS2Screen(_loc3_);
      }
      
      private function init() : void
      {
         this.addReciever();
         this.createLC();
      }
      
      private function sendMsgToAS2Screen(param1:String) : void
      {
         this.sendViaLC("channelAS2recieve","onRecieve",param1);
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
         this.sendMsgToAS2Screen(_loc3_);
      }
      
      private function sendViaLC(param1:String, param2:String, param3:String) : void
      {
         var _loc4_:int = 40000;
         param3 = escape(param3);
         this.lc_out.send(param1,"getReady");
         var _loc5_:int = Math.ceil(param3.length / _loc4_);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            this.lc_out.send(param1,"transferData",param3.substr(_loc4_ * _loc6_,_loc4_));
            _loc6_++;
         }
         this.lc_out.send(param1,"callMethodAS2",param2);
      }
      
      public function getVolume() : void
      {
         var _loc1_:String = "<getvolume />";
         this.sendMsgToAS2Screen(_loc1_);
      }
      
      private function getData(param1:String, ... rest) : void
      {
         this.dataParsing(param1,rest);
      }
      
      public function sendLeaveGame() : void
      {
         var _loc1_:String = "<leavegame />";
         this.sendMsgToAS2Screen(_loc1_);
      }
      
      public function sendPlayAgain() : void
      {
         var _loc1_:String = "<playagain />";
         this.sendMsgToAS2Screen(_loc1_);
      }
      
      private function dataParsing(param1:String, param2:Array = null) : void
      {
         switch(param1)
         {
            case "save_jpeg":
               this.mainAS3.dispatchEvent(new GameEvent(GameEvent.SAVE_JPEG,param2[0]));
               return;
            default:
               var _loc3_:String = unescape(param2[1]);
               this.commandFromAS2(_loc3_);
               return;
         }
      }
      
      public function sendChatMessage(param1:String) : void
      {
         var _loc2_:XML = <chat />;
         _loc2_.@str = param1;
         var _loc3_:String = _loc2_.toXMLString();
         this.sendMsgToAS2Screen(_loc3_);
      }
      
      public function getUGSettings() : void
      {
         var _loc1_:String = "<getugsettings/>";
         this.sendMsgToAS2Screen(_loc1_);
      }
      
      public function sendUGFinished(param1:XML) : void
      {
         var _loc2_:XML = <ugfinish/>;
         _loc2_.appendChild(param1);
         this.sendMsgToAS2Screen(_loc2_.toString());
      }
      
      public function getStaticData() : void
      {
         var _loc1_:String = "<getstaticdata/>";
         this.sendMsgToAS2Screen(_loc1_);
      }
      
      public function sendFirstTimePlayed() : void
      {
         var _loc1_:String = "<firsttime />";
         this.sendMsgToAS2Screen(_loc1_);
      }
      
      public function getGameData() : void
      {
         var _loc1_:String = "<getgamedata/>";
         this.sendMsgToAS2Screen(_loc1_);
      }
      
      public function getReady() : void
      {
         this.preMsg = "";
      }
      
      public function transferData(param1:String) : void
      {
         this.preMsg += param1;
      }
      
      public function sendSaveImage(param1:ByteArray) : void
      {
         ExternalInterface.call("save_image",param1);
      }
      
      public function sendGameStart(param1:String) : void
      {
         var _loc2_:String = "<gamestart cursor=\"" + param1 + "\" />";
         CLogger.trace("COMM AS3 sendGameStart " + _loc2_);
         this.sendMsgToAS2Screen(_loc2_);
      }
      
      private function addReciever() : void
      {
         try
         {
            ExternalInterface.addCallback("WrapperCall",this.getData);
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
         this.sendMsgToAS2Screen(_loc1_);
      }
      
      public function sendUGSave(param1:XML) : void
      {
         var _loc2_:XML = <ugsave/>;
         _loc2_.appendChild(param1);
         this.sendMsgToAS2Screen(_loc2_.toString());
      }
   }
}

