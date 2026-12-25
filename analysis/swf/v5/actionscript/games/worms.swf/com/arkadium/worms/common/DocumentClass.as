package com.arkadium.worms.common
{
   import com.arkadium.worms.game.data.GameSettings;
   import com.arkadium.worms.game.manager.ConnectionManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.system.Security;
   import lib.CLogger;
   
   [SWF(width="800",height="600",backgroundColor="#cccccc",frameRate="31")]
   public dynamic class DocumentClass extends MovieClip
   {
      
      public var _smcFPSMeter:Sprite;
      
      public var _smcPreLoader:MovieClip;
      
      public function DocumentClass()
      {
         super();
         addFrameScript(0,frame1,10,frame11);
         stop();
         addEventListener(Event.ENTER_FRAME,enterFrameListener);
         tabChildren = false;
         Security.allowDomain("*");
         addEventListener(GameEvent.GAME_DATA,onGameData,false,0,true);
         addEventListener(GameEvent.PAUSE,onPause,false,0,true);
         ConnectionManager.getInstance().addEventListener(GameEvent.GAME_OVER,onSendToRadica);
         ConnectionManager.getInstance().addEventListener(GameEvent.SHOW_HELP,onSendToRadica);
         addEventListener(Event.ADDED_TO_STAGE,onApplicationInit);
      }
      
      private function onApplicationInit(param1:Event) : void
      {
      }
      
      private function onSendToRadica(param1:GameEvent) : void
      {
         dispatchEvent(param1.clone());
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      private function onSendToServer(param1:GameEvent) : void
      {
         dispatchEvent(param1.clone());
      }
      
      private function enterFrameListener(param1:Event) : void
      {
         if(this.framesLoaded == this.totalFrames)
         {
            this.removeEventListener(Event.ENTER_FRAME,enterFrameListener);
         }
      }
      
      internal function frame11() : *
      {
         stop();
      }
      
      private function onAcceptPacket(param1:GameEvent) : void
      {
         ConnectionManager.getInstance().dispatchEvent(param1.clone());
      }
      
      private function visitArkadium() : *
      {
      }
      
      private function onPause(param1:GameEvent) : void
      {
         CLogger.trace("!!!!!!!!!!!!!!!!onPause");
         EventManager.getInstance().dispatchEvent(new ProjectEvent("PAUSE_GAME",param1.obj));
      }
      
      private function setChat() : void
      {
         var _loc1_:Object = new Object();
         _loc1_.mainCrdX = 620;
         _loc1_.mainCrdY = 100;
         _loc1_.userCrdX = 50;
         _loc1_.userCrdY = 500;
         _loc1_.oppCrdX = 700;
         _loc1_.oppCrdY = 500;
         dispatchEvent(new GameEvent(GameEvent.CHAT_PLACE,_loc1_));
      }
      
      private function onGameData(param1:GameEvent) : void
      {
         dispatchEvent(new GameEvent(GameEvent.GAME_START));
         GameSettings.mode = int(param1.obj["gameMode"]);
         GameSettings.volumeMusic = Number(param1.obj["musicVolume"]);
         GameSettings.volumeSound = Number(param1.obj["soundVolume"]);
         CLogger.trace(" +----- Game settings block ----- ");
         CLogger.trace(" | mode is " + (GameSettings.mode == 0 ? "single" : "multi"));
         CLogger.trace(" | music volume is " + GameSettings.volumeMusic);
         CLogger.trace(" | sound volume is " + GameSettings.volumeSound);
         CLogger.trace(" +------------------------------- ");
         GameSettings.gid = param1.obj["sGID"];
         GameSettings.bid = param1.obj["sBID"];
         GameSettings.uid = param1.obj["sUID"];
         GameSettings.opponentName = param1.obj["sOppName"];
         GameSettings.opponentAvatar = param1.obj["sOppAvat"];
         GameSettings.userName = param1.obj["sUsName"];
         GameSettings.userAvatar = param1.obj["sUsAvat"];
         CLogger.trace(" +---- Multiplayer settings ---- ");
         CLogger.trace(" | gid is " + GameSettings.gid);
         CLogger.trace(" | bid is " + GameSettings.bid);
         CLogger.trace(" | uid is " + GameSettings.uid);
         CLogger.trace(" | opp name is " + GameSettings.opponentName);
         CLogger.trace(" | opp avatar is " + GameSettings.opponentAvatar);
         CLogger.trace(" | usr name is " + GameSettings.userName);
         CLogger.trace(" | usr avatar is " + GameSettings.userAvatar);
         CLogger.trace(" +------------------------------- ");
         addEventListener(GameEvent.MP_MESSAGE_RECIEVE,onAcceptPacket);
         ConnectionManager.getInstance().addEventListener(GameEvent.MP_MESSAGE_SEND,onSendToServer);
         if(GameSettings.mode == 1)
         {
            setChat();
         }
         this.gotoAndPlay("Play");
      }
      
      private function onGetGamePlugin(param1:GameEvent) : void
      {
         GameSettings.gid = param1.obj["sGID"];
         GameSettings.bid = param1.obj["sBID"];
         GameSettings.uid = param1.obj["sUID"];
         trace();
         GameSettings.opponentName = param1.obj["sOppName"];
         GameSettings.opponentAvatar = param1.obj["sOppAvat"];
         GameSettings.userName = param1.obj["sUsName"];
         GameSettings.userAvatar = param1.obj["sUsAvat"];
         CLogger.trace(" +---- Multiplayer settings ---- ");
         CLogger.trace(" | gid is " + GameSettings.gid);
         CLogger.trace(" | bid is " + GameSettings.bid);
         CLogger.trace(" | uid is " + GameSettings.uid);
         CLogger.trace(" | opp name is " + GameSettings.opponentName);
         CLogger.trace(" | opp avatar is " + GameSettings.opponentAvatar);
         CLogger.trace(" | usr name is " + GameSettings.userName);
         CLogger.trace(" | usr avatar is " + GameSettings.userAvatar);
         CLogger.trace(" +------------------------------- ");
         addEventListener(GameEvent.MP_MESSAGE_RECIEVE,onAcceptPacket);
         ConnectionManager.getInstance().addEventListener(GameEvent.MP_MESSAGE_SEND,onSendToServer);
      }
   }
}

