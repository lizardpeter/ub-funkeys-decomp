package games
{
   import Arkone.Plugins.CMPGamePluginAS3;
   import com.adobe.images.*;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.system.*;
   import flash.utils.ByteArray;
   
   [SWF(width="800",height="600",backgroundColor="#000000",frameRate="30")]
   public class CGameAS3 extends MovieClip
   {
      
      private var sGameId:String;
      
      private var isFirstRun:String;
      
      internal var sUGGameMode:String;
      
      internal var rootAS3:*;
      
      private var chatData:XML;
      
      private var sGameURL:String;
      
      public var parseUGCommands:Function;
      
      internal var gameUGId:String;
      
      private var sGameMode:String;
      
      internal var loadedData:int;
      
      internal var nMusicVolume:Number;
      
      private var sSnapshot:String;
      
      private var chat:*;
      
      private var sHelp:String;
      
      private var max_y:Number;
      
      private var nGameOverScoreOpp:Number;
      
      public var inGame_getScore:Function;
      
      private var oGameDataObject:Object;
      
      private var sliderBg_mc:MovieClip;
      
      private var chatObj:Object;
      
      public var inGame_pauseGame:Function;
      
      private var nGameOverScore:Number;
      
      internal var sUserName:String;
      
      private var oBmd:BitmapData;
      
      private var sliderBorders:Rectangle;
      
      public var cMPGamePlugin:CMPGamePluginAS3;
      
      private var nGameOverResult:Number;
      
      private var slider_mc:MovieClip;
      
      internal var nSoundVolume:Number;
      
      internal var gameData:XML;
      
      private var PATH_GAME:String;
      
      public var leave_btn:SimpleButton;
      
      private var length:Number;
      
      internal var game:*;
      
      private var mcHelp:help_mc;
      
      private var min_y:Number;
      
      public function CGameAS3()
      {
         super();
      }
      
      private function onLeaveNoClick(param1:MouseEvent) : void
      {
         this.game.dispatchEvent(new GameEvent(GameEvent.PAUSE,false));
         this.removeChild(param1.target.parent);
      }
      
      public function init(param1:*) : void
      {
         this.rootAS3 = param1;
         this.rootAS3.Comm.getGameData();
         this.loadedData = 1;
         if(this.rootAS3.UG == "1")
         {
            this.loadedData = 2;
            this.rootAS3.Comm.getUGSettings();
         }
         this.rootAS3.MsgMng.getMessageById("leave_game");
         this.rootAS3.MsgMng.getMessageById("howto_game");
         this.rootAS3.MsgMng.getMessageById("mpgame_disconnect");
         this.rootAS3.MsgMng.getMessageById("mpgame_has_left");
      }
      
      private function onLeaveYesClick(param1:MouseEvent) : void
      {
         var _loc2_:XML = null;
         var _loc3_:XML = null;
         if(this.rootAS3.UG == "1")
         {
            if(this.sUGGameMode == "1")
            {
               _loc2_ = <notsave/>;
               _loc2_.@n = 1;
               this.rootAS3.Comm.sendUGSave(_loc2_);
            }
            else
            {
               _loc3_ = <data/>;
               _loc3_.@id = this.gameUGId;
               _loc3_.@rt = 0;
               _loc3_.@end = 0;
               _loc3_.@cn = 0;
               this.rootAS3.Comm.sendUGFinished(_loc3_);
            }
            return;
         }
         this.rootAS3.Comm.sendLeaveGame();
      }
      
      private function setVolume() : void
      {
         var _loc1_:SoundTransform = new SoundTransform();
         _loc1_.volume = this.nMusicVolume / 100;
         SoundMixer.soundTransform = _loc1_;
      }
      
      private function initGame() : void
      {
         this.game.addEventListener(GameEvent.GAME_OVER,this.onGameoverClick,false,0,true);
         this.game.addEventListener(GameEvent.GAME_START,this.onGameStart,false,0,true);
         this.game.addEventListener(GameEvent.SHOW_HELP,this.onShowHelp,false,0,true);
         this.game.addEventListener(GameEvent.MP_MESSAGE_SEND,this.onSendMPMessage,false,0,true);
         this.game.addEventListener(GameEvent.CHAT_PLACE,this.onSetChat,false,0,true);
         this.game.dispatchEvent(new GameEvent(GameEvent.GAME_DATA,this.oGameDataObject));
         this.leave_btn.addEventListener(MouseEvent.CLICK,this.onLeaveClick,false,0,true);
      }
      
      public function setData(param1:XML) : void
      {
         this.oGameDataObject = new Object();
         this.PATH_GAME = this.rootAS3.PATH_GAME;
         this.gameData = param1.game[0];
         this.sHelp = this.gameData.txt;
         this.sGameId = this.gameData.@id;
         this.nMusicVolume = Number(param1.volume.@mv);
         this.nSoundVolume = Number(param1.volume.@sv);
         this.sGameMode = param1.settings.@mode;
         this.sUGGameMode = param1.settings.@ugmode;
         this.sUserName = param1.settings.@un;
         this.oGameDataObject.sUsAvat = param1.settings.@ua;
         this.isFirstRun = param1.settings.@isFirst;
         if(this.sGameMode == "1")
         {
            this.oGameDataObject.sBID = param1.settings.@bid;
            this.oGameDataObject.sUID = param1.settings.@uid;
            this.oGameDataObject.sOppName = param1.settings.@on;
            this.oGameDataObject.sOppAvat = param1.settings.@oa;
            this.chatData = param1.chat.phrase[0];
         }
         else
         {
            this.oGameDataObject.sBID = "-1";
            this.oGameDataObject.sUID = "-1";
            this.oGameDataObject.sOppName = "-1";
            this.oGameDataObject.sOppAvat = "-1";
         }
         this.oGameDataObject.sGID = this.sGameId;
         this.oGameDataObject.gameMode = this.sGameMode;
         this.oGameDataObject.musicVolume = this.nMusicVolume;
         this.oGameDataObject.soundVolume = this.nSoundVolume;
         this.oGameDataObject.sUsName = this.sUserName;
         --this.loadedData;
         if(this.loadedData == 0)
         {
            this.loadAS3Game();
         }
      }
      
      internal function loadAS3Game() : void
      {
         this.sGameURL = this.sUGGameMode == "1" ? this.gameData.@editor : this.gameData.@url;
         var _loc1_:Loader = new Loader();
         _loc1_.addEventListener("mx.managers.SystemManager.isBootstrapRoot",this.systemManagerHandler);
         _loc1_.addEventListener("mx.managers.SystemManager.isStageRoot",this.systemManagerHandler);
         this.addChildAt(_loc1_,0);
         _loc1_.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onGameLoaded,false,0,true);
         _loc1_.load(new URLRequest(this.PATH_GAME + this.sGameURL));
      }
      
      private function setChatCrds(param1:Object, param2:Object, param3:Object) : void
      {
         this.chatObj = new Object();
         this.chatObj.mainCrdX = param1.x;
         this.chatObj.mainCrdY = param1.y;
         this.chatObj.userCrdX = param2.x;
         this.chatObj.userCrdY = param2.y;
         this.chatObj.oppCrdX = param3.x;
         this.chatObj.oppCrdY = param3.y;
         this.loadChat();
      }
      
      private function onSliderRelease(param1:MouseEvent) : void
      {
         this.slider_mc.stopDrag();
         this.removeEventListener(MouseEvent.MOUSE_MOVE,this.onSliderMove);
      }
      
      private function onGameOverLoaded(param1:Event) : void
      {
         if(this.nGameOverResult == 4 || this.nGameOverResult == 5)
         {
            this.opponentLeavesGame(this.nGameOverResult);
         }
         var _loc2_:Bitmap = param1.target.content;
         _loc2_.x = 400 - Math.round(_loc2_.width / 2);
         _loc2_.y = 400 - Math.round(_loc2_.height / 2);
         this.addChild(param1.target.content);
         this.makeSnapshot();
      }
      
      private function onLeaveClick(param1:MouseEvent) : void
      {
         this.game.dispatchEvent(new GameEvent(GameEvent.PAUSE,true));
         var _loc2_:popup_mc = new popup_mc();
         _loc2_.x = 400;
         _loc2_.y = 300;
         this.addChild(_loc2_);
         this.rootAS3.MsgMng.getMessageById("leave_game",_loc2_._txt);
         this.setLabelForMe(_loc2_.yes_btn,"label_yes");
         this.setLabelForMe(_loc2_.no_btn,"label_no");
         _loc2_.yes_btn.addEventListener(MouseEvent.CLICK,this.onLeaveYesClick);
         _loc2_.no_btn.addEventListener(MouseEvent.CLICK,this.onLeaveNoClick);
      }
      
      public function parseAS2Commands(param1:XML) : void
      {
         var _loc2_:String = param1.name().toString();
         switch(_loc2_)
         {
            case "mp":
               this.getMPpackage(param1);
               break;
            case "gamesettings":
               this.setData(param1);
               break;
            case "chat":
               this.getChatMessage(param1);
               break;
            default:
               this.parseUGCommands(param1);
         }
      }
      
      private function getChatMessage(param1:XML) : void
      {
         var _loc2_:String = param1.@str;
         this.chat.dispatchEvent(new GameEvent(GameEvent.CHAT_MESSAGE_RECIEVE,{"str":_loc2_}));
      }
      
      private function loadChat() : void
      {
         var _loc1_:Loader = new Loader();
         _loc1_.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onChatLoaded,false,0,true);
         _loc1_.load(new URLRequest(this.PATH_GAME + "chatAS3.swf"));
      }
      
      private function onGameStart(param1:GameEvent = null) : void
      {
         var _loc2_:String = "false";
         this.rootAS3.Comm.sendGameStart(_loc2_);
      }
      
      private function onSliderPress(param1:MouseEvent) : void
      {
         this.slider_mc.startDrag(false,this.sliderBorders);
         this.addEventListener(MouseEvent.MOUSE_MOVE,this.onSliderMove,false,0,true);
      }
      
      private function onSaveJpeg(param1:GameEvent) : void
      {
         var _loc2_:String = null;
         var _loc4_:String = null;
         if(param1.obj == "0")
         {
            _loc2_ = "misc/tmp/gosnapshot.jpg";
         }
         else
         {
            CLogger.trace("COULD NOT SAVE JPEG!!!");
            _loc4_ = this.gameData.@url;
            _loc2_ = _loc4_.substring(0,_loc4_.indexOf(".swf"));
            _loc2_ = "misc/std_go_" + _loc2_.toLowerCase() + ".jpg";
         }
         var _loc3_:String = "<snapshot str=\"" + _loc2_ + "\" id=\"0\" result=\"" + this.nGameOverResult + "\" oppscore=\"" + this.nGameOverScoreOpp + "\" score=\"" + this.nGameOverScore + "\" />";
         fscommand("SendMsg","<?xml version=\"1.0\" encoding=\"UTF-8\"?><commands><as3_transit idfrom=\"1\" xml=\"\">" + _loc3_ + "</as3_transit></commands>");
         this.rootAS3.removeEventListener(GameEvent.SAVE_JPEG,this.onSaveJpeg);
      }
      
      private function onSliderMove(param1:MouseEvent) : void
      {
         var _loc2_:Number = this.length / (this.mcHelp.help_txt.maxScrollV - 1);
         var _loc3_:Number = Math.abs(this.min_y - this.length - this.slider_mc.y);
         this.mcHelp.help_txt.scrollV = Math.round(_loc3_ / _loc2_) + 1;
      }
      
      private function hideHelp(param1:MouseEvent) : void
      {
         this.removeChild(param1.target.parent);
         this.game.dispatchEvent(new GameEvent(GameEvent.PAUSE,false));
         if(this.isFirstRun == "true")
         {
            this.isFirstRun = "false";
            this.rootAS3.Comm.sendFirstTimePlayed();
            this.initGame();
         }
      }
      
      private function getMPpackage(param1:XML) : void
      {
         var _loc2_:XML = param1.children()[0];
         CLogger.trace("MP MESSAGE RECIEVE :: " + _loc2_.toXMLString());
         this.game.dispatchEvent(new GameEvent(GameEvent.MP_MESSAGE_RECIEVE,{"xml":_loc2_}));
      }
      
      private function setLabelForMe(param1:SimpleButton, param2:String) : void
      {
         var _loc3_:* = new btnUp_mc();
         var _loc4_:* = new btnOver_mc();
         var _loc5_:* = new btnDown_mc();
         this.rootAS3.MsgMng.getMessageById(param2,_loc3_._txt);
         this.rootAS3.MsgMng.getMessageById(param2,_loc4_._txt);
         this.rootAS3.MsgMng.getMessageById(param2,_loc5_._txt);
         param1.overState = _loc4_;
         param1.upState = _loc3_;
         param1.downState = _loc5_;
      }
      
      private function onSendMPMessage(param1:GameEvent) : void
      {
         CLogger.trace("MP MESSAGE SEND :: " + param1.obj.toXMLString());
         this.rootAS3.Comm.sendMPMessage(param1.obj);
      }
      
      private function onGameoverClick(param1:GameEvent) : void
      {
         this.game.dispatchEvent(new GameEvent(GameEvent.PAUSE,true));
         this.nGameOverScore = param1.obj.score ? Number(param1.obj.score) : 0;
         this.nGameOverScoreOpp = param1.obj.oppScore ? Number(param1.obj.oppScore) : 0;
         this.nGameOverResult = param1.obj.result ? Number(param1.obj.result) : 0;
         this.sSnapshot = "";
         this.oBmd = new BitmapData(800,600);
         this.oBmd.draw(this);
         var _loc2_:String = this.rootAS3.LOC;
         var _loc3_:String = _loc2_ != "null" ? "game_over_" + _loc2_.toString() + ".png" : "game_over.png";
         var _loc4_:Loader = new Loader();
         _loc4_.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onGameOverLoaded,false,0,true);
         _loc4_.load(new URLRequest(this.PATH_GAME + _loc3_));
      }
      
      private function onChatLoaded(param1:Event) : void
      {
         this.chat = param1.target.content;
         param1.target.content.init(this.chatData,this.rootAS3.Comm,this.chatObj);
         this.addChild(param1.target.content);
      }
      
      private function makeSnapshot(param1:Event = null) : void
      {
         var _loc2_:String = "misc/tmp/gosnapshot.jpg";
         var _loc3_:JPGEncoder = new JPGEncoder(85);
         var _loc4_:ByteArray = _loc3_.encode(this.oBmd);
         var _loc5_:String = Base64.encodeByteArray(_loc4_);
         fscommand("SendMsg","<?xml version=\"1.0\" encoding=\"UTF-8\"?><commands><save_jpeg idfrom=\"" + this.rootAS3.getId() + "\" str=\"" + _loc5_ + "\" name=\"" + _loc2_ + "\" /></commands>");
         this.rootAS3.addEventListener(GameEvent.SAVE_JPEG,this.onSaveJpeg,false,0,true);
      }
      
      private function onGameLoaded(param1:Event) : void
      {
         this.game = param1.target.content;
         if(this.isFirstRun == "true" && this.sGameMode == "0" && this.sUGGameMode == "undefined")
         {
            this.onShowHelp();
         }
         else
         {
            this.isFirstRun = "false";
            this.rootAS3.Comm.sendFirstTimePlayed();
            this.initGame();
         }
      }
      
      private function onShowHelp(param1:GameEvent = null) : void
      {
         this.mcHelp = new help_mc();
         this.mcHelp.help_txt.text = this.sHelp;
         this.rootAS3.MsgMng.getMessageById("howto_game",this.mcHelp.howto_txt);
         this.mcHelp.ok_btn.addEventListener(MouseEvent.CLICK,this.hideHelp);
         this.initScroll();
         this.slider_mc.visible = this.mcHelp.help_txt.maxScrollV > 1;
         this.sliderBg_mc.visible = this.mcHelp.help_txt.maxScrollV > 1;
         this.slider_mc.y = 163;
         this.mcHelp.help_txt.scrollV = 0;
         this.addChild(this.mcHelp);
         this.game.dispatchEvent(new GameEvent(GameEvent.PAUSE,true));
      }
      
      private function closePopUp(param1:MouseEvent) : void
      {
         removeChild(param1.target.parent);
      }
      
      private function opponentLeavesGame(param1:Number) : void
      {
         var _loc2_:String = null;
         var _loc3_:* = new closePopup_mc();
         _loc3_.y = -100;
         addChild(_loc3_);
         _loc3_.yes_btn.visible = false;
         _loc3_.no_btn.visible = false;
         _loc3_.ok_btn.visible = false;
         _loc3_.close_btn.addEventListener(MouseEvent.CLICK,this.closePopUp,false,0,true);
         if(param1 == 4)
         {
            this.rootAS3.MsgMng.getMessageById("mpgame_disconnect",_loc3_.msg_txt,this.oGameDataObject.sOppName);
         }
         else
         {
            this.rootAS3.MsgMng.getMessageById("mpgame_has_left",_loc3_.msg_txt,this.oGameDataObject.sOppName);
         }
      }
      
      private function systemManagerHandler(param1:Event) : void
      {
         param1.preventDefault();
      }
      
      private function onSetChat(param1:GameEvent = null) : void
      {
         CLogger.trace("onSetChat");
         if(!param1.obj)
         {
            param1.obj = {};
         }
         this.chatObj = new Object();
         this.chatObj.mainCrdX = param1.obj.mainCrdX ? param1.obj.mainCrdX : 620;
         this.chatObj.mainCrdY = param1.obj.mainCrdY ? param1.obj.mainCrdY : 200;
         this.chatObj.userCrdX = param1.obj.userCrdX ? param1.obj.userCrdX : 50;
         this.chatObj.userCrdY = param1.obj.userCrdY ? param1.obj.userCrdY : 500;
         this.chatObj.oppCrdX = param1.obj.oppCrdX ? param1.obj.oppCrdX : 700;
         this.chatObj.oppCrdY = param1.obj.oppCrdY ? param1.obj.oppCrdY : 500;
         this.setChatCrds({
            "x":this.chatObj.mainCrdX,
            "y":this.chatObj.mainCrdY
         },{
            "x":this.chatObj.userCrdX,
            "y":this.chatObj.userCrdY
         },{
            "x":this.chatObj.oppCrdX,
            "y":this.chatObj.oppCrdY
         });
      }
      
      private function initScroll() : void
      {
         this.slider_mc = this.mcHelp.slider_mc;
         this.sliderBg_mc = this.mcHelp.sliderBg_mc;
         this.slider_mc.visible = false;
         this.sliderBg_mc.visible = false;
         this.min_y = 438;
         this.max_y = 163;
         this.length = this.min_y - this.max_y;
         this.sliderBorders = new Rectangle(this.slider_mc.x,this.max_y,0,this.length);
         this.slider_mc.addEventListener(MouseEvent.MOUSE_DOWN,this.onSliderPress,false,0,true);
         this.slider_mc.addEventListener(MouseEvent.MOUSE_UP,this.onSliderRelease,false,0,true);
         this.addEventListener(MouseEvent.MOUSE_UP,this.onSliderRelease,false,0,true);
      }
   }
}

