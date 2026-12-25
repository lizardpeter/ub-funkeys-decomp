package games
{
   import com.adobe.images.*;
   import flash.display.*;
   import flash.events.*;
   import flash.system.*;
   import flash.utils.ByteArray;
   
   [SWF(width="800",height="600",backgroundColor="#000000",frameRate="30")]
   public class CGameUG extends CGameAS3
   {
      
      private var namesArr:Array;
      
      private var XMLToSend:XML;
      
      private var gameDataUG:XML;
      
      private var creatorName:String;
      
      private var bFirstTimeGetFunkey:Boolean;
      
      private var gameURL:String;
      
      private var levelDataUG:XML;
      
      private var gameName:String;
      
      private var connectedFunkey:Object;
      
      private var assetsURL:String;
      
      private var overPopup:CUGGameover;
      
      public var funkeyChangedCallback:Function;
      
      public function CGameUG()
      {
         super();
         this.bFirstTimeGetFunkey = true;
         parseUGCommands = this.parseCommandsForUG;
      }
      
      public function getConnectedFunkey() : Object
      {
         CLogger.trace("UG GAME :: getConnectedFunkey");
         return this.connectedFunkey;
      }
      
      public function startGame() : void
      {
         CLogger.trace("UG GAME :: startGame");
      }
      
      private function onGameOver(param1:GameEvent) : void
      {
         var _loc2_:int = int(param1.obj.rating);
         var _loc3_:int = int(param1.obj.coins);
         var _loc4_:XML = <data/>;
         _loc4_.@id = gameUGId;
         _loc4_.@rt = _loc2_;
         _loc4_.@end = 1;
         _loc4_.@cn = _loc3_;
         rootAS3.Comm.sendUGFinished(_loc4_);
      }
      
      public function saveGame(param1:String, param2:XML, param3:BitmapData, param4:int) : void
      {
         var _loc12_:* = undefined;
         if(this.gameName != param1 && Boolean(this.checkExistingName(param1)))
         {
            _loc12_ = new closePopup_mc();
            addChild(_loc12_);
            _loc12_.msg_txt.text = new String("This name is taken. Please choose another one.").toUpperCase();
            _loc12_.yes_btn.visible = false;
            _loc12_.no_btn.visible = false;
            _loc12_.close_btn.visible = false;
            _loc12_.ok_btn.addEventListener(MouseEvent.CLICK,this.closePopUp,false,0,true);
            return;
         }
         var _loc5_:String = this.gameURL + param1 + ".jpg";
         var _loc6_:MovieClip = new MovieClip();
         var _loc7_:Bitmap = new Bitmap(param3,"auto",true);
         _loc7_.width = 260;
         _loc7_.height = 200;
         _loc6_.addChild(_loc7_);
         var _loc8_:BitmapData = new BitmapData(260,200);
         _loc8_.draw(_loc6_);
         var _loc9_:JPGEncoder = new JPGEncoder(85);
         var _loc10_:ByteArray = _loc9_.encode(_loc8_);
         var _loc11_:String = Base64.encodeByteArray(_loc10_);
         fscommand("SendMsg","<?xml version=\"1.0\" encoding=\"UTF-8\"?><commands><save_jpeg idfrom=\"" + rootAS3.getId() + "\" str=\"" + _loc11_ + "\" name=\"" + _loc5_ + "\" /></commands>");
         this.XMLToSend = <level/>;
         this.XMLToSend.@n = param1;
         this.XMLToSend.@tnurl = _loc5_;
         this.XMLToSend.appendChild(<level_data/>);
         this.XMLToSend.level_data.appendChild(param2);
         rootAS3.addEventListener(GameEvent.SAVE_JPEG,this.onSaveThumbnail,false,0,true);
      }
      
      private function onSaveThumbnail(param1:GameEvent) : void
      {
         if(param1.obj == "0")
         {
            rootAS3.Comm.sendUGSave(this.XMLToSend);
         }
         else
         {
            CLogger.trace("COULD NOT SAVE JPEG!!!");
         }
         rootAS3.removeEventListener(GameEvent.SAVE_JPEG,this.onSaveThumbnail);
      }
      
      public function getMusicLevel() : Number
      {
         CLogger.trace("UG GAME :: getMusicLevel");
         return nMusicVolume;
      }
      
      public function getSettings() : XML
      {
         CLogger.trace("UG GAME :: getSettings");
         var _loc1_:XML = new XML("<?xml version=\"1.0\"?><settings><assets>" + this.assetsURL + "</assets></settings>");
         _loc1_.appendChild(this.gameDataUG);
         return _loc1_;
      }
      
      private function checkExistingName(param1:String) : Boolean
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.namesArr.length)
         {
            if(this.namesArr[_loc2_] == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function parseCommandsForUG(param1:XML) : void
      {
         var _loc2_:String = param1.name().toString();
         switch(_loc2_)
         {
            case "getconnectedfunkey":
               this.setConnectedFunkey(param1);
               break;
            case "getugsettings":
               this.setUGSettings(param1);
               break;
            case "mp":
         }
      }
      
      public function finishGame(param1:Boolean, param2:uint, param3:Boolean) : void
      {
         CLogger.trace("UG GAME :: finishGame nScore " + param2);
         if(this.checkExistingName(this.gameName))
         {
            rootAS3.Comm.sendLeaveGame();
            return;
         }
         this.overPopup = new CUGGameover(this.gameName,this.creatorName,param2,this.awardCoins(param2));
         this.overPopup.addEventListener(GameEvent.UG_OVER,this.onGameOver);
         this.overPopup.addEventListener(GameEvent.UG_AGAIN,this.onPlayAgain);
         addChildAt(this.overPopup,getChildIndex(leave_btn));
      }
      
      private function setConnectedFunkey(param1:XML) : void
      {
         var _loc2_:String = param1.@funkid;
         var _loc3_:String = param1.@famid;
         var _loc4_:String = param1.@jamid;
         this.connectedFunkey = {
            "funkeyID":_loc2_,
            "familiarID":_loc3_,
            "jammerID":_loc4_
         };
         if(!this.bFirstTimeGetFunkey && Boolean(this.funkeyChangedCallback))
         {
            this.funkeyChangedCallback();
         }
         else
         {
            this.bFirstTimeGetFunkey = false;
            var _loc6_:int = int(loadedData - 1);
            loadedData = _loc6_;
            if(loadedData == 0)
            {
               loadAS3Game();
            }
         }
      }
      
      public function getSoundFXLevel() : Number
      {
         CLogger.trace("UG GAME :: getSoundFXLevel");
         return nSoundVolume;
      }
      
      public function setPauseGameCallback(param1:Function) : void
      {
         CLogger.trace("UG GAME :: setPauseGameCallback");
      }
      
      private function onPlayAgain(param1:GameEvent) : void
      {
         CLogger.trace("onPlayAgain " + numChildren);
         while(numChildren > 1)
         {
            removeChildAt(0);
         }
         loadAS3Game();
      }
      
      public function setFunkeyChangedCallback(param1:Function) : void
      {
         CLogger.trace("UG GAME :: setFunkeyChangedCallback");
         this.funkeyChangedCallback = param1;
      }
      
      private function closePopUp(param1:MouseEvent) : void
      {
         removeChild(param1.target.parent);
      }
      
      private function awardCoins(param1:Number) : Number
      {
         var _loc2_:Number = NaN;
         var _loc3_:XMLList = gameData["points-to-coins"];
         var _loc4_:int = _loc3_.length();
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            if(param1 >= Number(_loc3_[_loc5_].@points))
            {
               _loc2_ = Number(_loc3_[_loc5_].@coins);
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      private function setUGSettings(param1:XML) : void
      {
         this.namesArr = new Array();
         this.gameDataUG = new XML(param1.game);
         this.gameURL = param1.gamesettings.@url;
         gameUGId = param1.gamesettings.@ugid;
         this.namesArr = param1.gamesettings.@name_arr.split("|");
         this.assetsURL = param1.gamesettings.@assetsurl;
         nMusicVolume = param1.gamesettings.@mv;
         nSoundVolume = param1.gamesettings.@sv;
         this.gameName = param1.level.level.@n;
         this.creatorName = param1.level.level.@un;
         this.levelDataUG = new XML(param1.level.level.level_data.children()[0]);
         rootAS3.Comm.getConnectedFunkey();
      }
      
      public function loadGame() : Object
      {
         var _loc1_:Object = new Object();
         _loc1_.mode = sUGGameMode;
         _loc1_.username = sUserName;
         _loc1_.gamename = "r";
         _loc1_.rating = "3";
         if(this.levelDataUG.toXMLString().length != 0)
         {
            _loc1_.xml = this.levelDataUG;
         }
         else
         {
            _loc1_.xml = <scene>
								<musicSoundResourceId>sound-music</musicSoundResourceId>
								<width>800</width>
								<height>600</height>
								<timeLimit>120</timeLimit>
								<lives>3</lives>
								<keepScore>true</keepScore>
								<layer>
									<id>background</id>
								</layer>
								<layer>
									<id>foreground</id>
								</layer>
							</scene>;
         }
         return _loc1_;
      }
   }
}

