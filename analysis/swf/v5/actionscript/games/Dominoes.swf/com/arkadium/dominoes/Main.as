package com.arkadium.dominoes
{
   import com.arkadium.dominoes.audio.Sounds;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   [SWF(width="800",height="600",backgroundColor="#ffffff",frameRate="31")]
   public class Main extends Sprite
   {
      
      public static const TEST_MODE:Boolean = true;
      
      public static var IS_SINGLE:Boolean = true;
      
      public static var PAUSE:Boolean = false;
      
      private var _container:*;
      
      private var _MPBoard:MultiplayerBoard;
      
      private var _btnHelp:SimpleButton;
      
      private var _oGameData:Object;
      
      public var _message:MessagePanel;
      
      private var _sprPlayerNames:mcPlayerNames;
      
      private var _oGamePlugin:Object;
      
      private var _sprP1Head:MovieClip;
      
      private var _sprP2Head:MovieClip;
      
      private var _board:Board;
      
      private var _serverPlugin:ServerPlugin;
      
      private var _txtP1Name:TextField;
      
      private var _txtP2Name:TextField;
      
      public function Main()
      {
         super();
         addEventListener(GameEvent.GAME_DATA,this.onGetData);
         addEventListener(GameEvent.MP_MESSAGE_RECIEVE,this.onGetMP);
         addEventListener(GameEvent.PAUSE,this.onGetPause);
      }
      
      private function setParentUI() : void
      {
         var chatObj:Object = new Object();
         chatObj.mainCrdX = 620;
         chatObj.mainCrdY = 100;
         chatObj.userCrdX = 50;
         chatObj.userCrdY = 500;
         chatObj.oppCrdX = 700;
         chatObj.oppCrdY = 500;
         dispatchEvent(new GameEvent(GameEvent.CHAT_PLACE,chatObj));
      }
      
      private function onGetData(e:GameEvent) : void
      {
         Trace.game("onGetData",e.obj.gameMode);
         if(e.obj.gameMode == 0)
         {
            dispatchEvent(new GameEvent(GameEvent.GAME_START,{"cursor":false}));
         }
         this.setParentUI();
         this._oGameData = e.obj;
         this._oGameData.userName = e.obj.sUsName;
         this._oGameData.oppName = e.obj.sOppName;
         Sounds.instance.volume = e.obj.soundVolume / 200;
         if(e.obj.gameMode == 1)
         {
            IS_SINGLE = false;
         }
         else
         {
            IS_SINGLE = true;
         }
         this.onAddedToStage();
      }
      
      private function onBoardMessage(e:MessageEvent) : void
      {
         this._message.show(e.message);
      }
      
      private function onGetMP(e:GameEvent) : void
      {
         if(e.obj.xml.name() == "sg")
         {
            dispatchEvent(new GameEvent(GameEvent.GAME_START,{"cursor":false}));
         }
         this._serverPlugin.handleMessage(e.obj.xml);
      }
      
      private function subscribeToEvents() : void
      {
      }
      
      private function initMultiplayer() : void
      {
         IS_SINGLE = false;
         this._MPBoard = new MultiplayerBoard();
         this._MPBoard.addEventListener(GameEvent.GAME_OVER,this.onGameOver);
         this._MPBoard.addEventListener(Board.MESSAGE,this.onBoardMessage);
         this.subscribeToEvents();
         this._serverPlugin = new ServerPlugin({
            "mpBoard":this._MPBoard,
            "bid":this._oGameData.sBID,
            "main":this,
            "uid":this._oGameData.sUID
         });
         addChild(this._MPBoard);
      }
      
      private function onServerMessage(e:Event) : void
      {
      }
      
      private function init(e:Event = null) : void
      {
         this._message = new MessagePanel(this);
         this._sprPlayerNames = new mcPlayerNames();
         addChild(this._sprPlayerNames);
         this._message.show("start");
         this._txtP1Name = this._sprPlayerNames.p1Name;
         this._txtP2Name = this._sprPlayerNames.p2Name;
         try
         {
            this._txtP1Name.text = this._oGameData.userName;
            this._txtP2Name.text = this._oGameData.oppName;
            if(this._txtP1Name.text.length > 8)
            {
               this._txtP1Name.text = this._txtP1Name.text.substring(0,7) + "...";
            }
            if(this._txtP2Name.text.length > 8)
            {
               this._txtP2Name.text = this._txtP2Name.text.substring(0,7) + "...";
            }
         }
         catch(e:*)
         {
            _txtP1Name.text = "Tadd";
            _txtP2Name.text = "Tadd";
         }
         if(Boolean(this._oGameData) && this._oGameData.oppName == "-1")
         {
            this._txtP2Name.text = "Tadd";
         }
         this.initFunkeyHead();
         this.addPauseButton();
         Sounds.instance.gameLoop();
      }
      
      private function onAddedToStage(e:Event = null) : void
      {
         try
         {
            Trace.game("onAddedToStage",this._oGameData.gameMode,IS_SINGLE);
         }
         catch(e:*)
         {
         }
         if(IS_SINGLE)
         {
            this.initSinglePlayer();
            this.init();
         }
         else
         {
            this.initMultiplayer();
            this.init();
         }
      }
      
      private function onGameOver(e:GameEvent) : void
      {
         dispatchEvent(new GameEvent(GameEvent.GAME_OVER,{"score":e.obj.score}));
         trace("dead baby");
         trace(e.obj.score);
      }
      
      private function addPauseButton() : void
      {
         this._btnHelp = addChild(new btnHelp()) as btnHelp;
         this._btnHelp.addEventListener(MouseEvent.CLICK,this.onPauseClick);
         this._btnHelp.x = this._btnHelp.y = 30;
      }
      
      private function initFunkeyHead() : void
      {
         var p1Head:mcHeadAvatar = new mcHeadAvatar();
         var p2Head:mcHeadAvatar = new mcHeadAvatar();
         p1Head.x = 50;
         p2Head.x = 688;
         p1Head.y = p2Head.y = 492;
         try
         {
            p1Head.gotoAndStop("_" + this._oGameData.sUsAvat);
         }
         catch(e:*)
         {
         }
         try
         {
            p2Head.gotoAndStop("_" + this._oGameData.sOppAvat);
         }
         catch(e:*)
         {
         }
         addChild(p1Head);
         addChild(p2Head);
      }
      
      private function onPauseClick(e:Event) : void
      {
         dispatchEvent(new GameEvent(GameEvent.SHOW_HELP));
      }
      
      private function initSinglePlayer() : void
      {
         IS_SINGLE = true;
         this._board = new Board();
         this._board.addEventListener(Board.MESSAGE,this.onBoardMessage);
         this._board.addEventListener(GameEvent.GAME_OVER,this.onGameOver);
         addChild(this._board);
      }
      
      private function onGetPause(e:GameEvent) : void
      {
         PAUSE = e.obj;
      }
   }
}

