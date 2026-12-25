package com.arkadium.dominoes
{
   import com.arkadium.dominoes.bone.TableBone;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.setTimeout;
   
   public class ServerPlugin extends EventDispatcher
   {
      
      public static const MESSAGE:String = "serverMessage";
      
      private static const START_DEAL:String = "sd";
      
      private static const START_GAME:String = "sg";
      
      private static const NEXT_TURN:String = "nt";
      
      private static const NEW_BONES:String = "nb";
      
      private static const BONE_REMOVED:String = "br";
      
      private static const MOVE_REQUEST:String = "mv";
      
      private static const LEAVE_REQUEST:String = "lv";
      
      private static const GAME_OVER:String = "go";
      
      private static const PLAY_AGAIN:String = "pa";
      
      private static const END_LEVEL:String = "ed";
      
      private var _mvCounter:int = 0;
      
      private var _ntCounter:int = 0;
      
      private var _main:Main;
      
      private var _boardId:int;
      
      private var _userId:int;
      
      private var _board:MultiplayerBoard;
      
      private var _isLostLife:Boolean = false;
      
      private var _time:int;
      
      private var _isMakeMoveOnce:Boolean = false;
      
      public function ServerPlugin($o:Object)
      {
         super();
         this._main = $o.main;
         this._board = $o.mpBoard;
         this._boardId = $o.bid;
         this._board.addEventListener(MultiplayerBoard.HIGHLIGHTER_CLICK,this.sendMoveReport);
         this._board.addEventListener(TableBone.BONE_REACHED_PLACE,this.sendReadyToTurn);
         this.sendReadyToPlay();
      }
      
      private function reportGameOver() : void
      {
         var gameResult:int = 0;
         if(this._board.myScore > this._board.oppScore)
         {
            gameResult = 0;
         }
         if(this._board.myScore < this._board.oppScore)
         {
            gameResult = 1;
         }
         if(this._board.myScore == this._board.oppScore)
         {
            gameResult = 2;
         }
         this._main.dispatchEvent(new GameEvent(GameEvent.GAME_OVER,{
            "score":this._board.myScore,
            "result":gameResult,
            "oppScore":this._board.oppScore
         }));
      }
      
      private function sendToServer($xml:XML) : void
      {
         var XMLToSend:XML = new XML($xml);
         this._main.dispatchEvent(new GameEvent(GameEvent.MP_MESSAGE_SEND,XMLToSend));
         Trace.game("[ TO SERVER]",XMLToSend.toXMLString());
      }
      
      private function sendPlayAgainRequest() : void
      {
         var XMLToSend:XML = <pa/>;
         XMLToSend.@bid = this._boardId;
         this.sendToServer(XMLToSend);
      }
      
      private function sendMoveReport(e:ObjectEvent) : void
      {
         var XMLToSend:XML = <mv/>;
         XMLToSend.@s = int(e.obj.isleft);
         XMLToSend.@bid = this._boardId;
         XMLToSend.@b = e.obj.index;
         XMLToSend.@p = this._userId;
         this.sendToServer(XMLToSend);
         Trace.game("ServerPlugin sendMoveReport " + XMLToSend.toXMLString());
         this._board.currentBonesHolder.alreadyMoved = true;
      }
      
      private function sendReadyToPlay() : void
      {
         var XMLToSend:XML = <rp/>;
         XMLToSend.@bid = this._boardId;
         this.sendToServer(XMLToSend);
         this._board.hideLetters();
      }
      
      private function sendReadyToTurn(e:Event) : void
      {
         var XMLToSend:XML = <rt/>;
         XMLToSend.@bid = this._boardId;
         this.sendToServer(XMLToSend);
      }
      
      public function handleMessage($msg:XML = null) : void
      {
         var xml:XML = null;
         var arrBones:Array = null;
         var incommingResult:int = 0;
         var gameResult:int = 0;
         xml = $msg;
         var strNodeName:String = xml.name();
         Trace.game("[  FROM SERVER ]",$msg.toXMLString());
         switch(strNodeName)
         {
            case "lv":
               break;
            case START_DEAL:
               this._board.dealInitialBones(this._time,xml.@b.split(","));
               break;
            case START_GAME:
               this._userId = xml.@p;
               this._time = xml.@t;
               break;
            case NEXT_TURN:
               if(xml.@b.length() == 1)
               {
                  this._board.newTurn(xml.@p,xml.@b.split(","));
               }
               else
               {
                  this._board.newTurn(xml.@p == this._userId,new Array());
               }
               if(this._isLostLife)
               {
                  this._board.loseLife(xml.@p != this._userId);
               }
               this._isLostLife = true;
               break;
            case MOVE_REQUEST:
               this._board.currentBonesHolder.alreadyMoved = true;
               this._board.moveBone(xml.@b,xml.@s);
               this._isLostLife = false;
               break;
            case NEW_BONES:
               this._board.dealPlayerBones(xml.@b.split(","));
               break;
            case BONE_REMOVED:
               this._board.dealCPUBones(xml.@n);
               break;
            case PLAY_AGAIN:
               trace(" play again ");
               this.sendReadyToPlay();
               break;
            case END_LEVEL:
               trace(" end level ");
               arrBones = new Array();
               arrBones = xml.@o.split(",");
               this._board.showOppTiles(arrBones);
               this._board.endLevel(arrBones);
               this._board.level++;
               if(this._board.level != 4)
               {
                  setTimeout(this.sendReadyToPlay,2000);
               }
               break;
            case LEAVE_REQUEST:
            case GAME_OVER:
               incommingResult = int(xml.@r);
               if(this._board.myScore > this._board.oppScore)
               {
                  gameResult = 0;
               }
               if(this._board.myScore < this._board.oppScore)
               {
                  gameResult = 1;
               }
               if(this._board.myScore == this._board.oppScore)
               {
                  gameResult = 2;
               }
               Trace.game("GameEvent.GAME_OVER " + this._board.myScore + "   " + this._board.oppScore);
               if(incommingResult < 3)
               {
                  this._main.dispatchEvent(new GameEvent(GameEvent.GAME_OVER,{
                     "score":this._board.myScore,
                     "result":gameResult,
                     "oppScore":this._board.oppScore
                  }));
               }
               else
               {
                  this._main.dispatchEvent(new GameEvent(GameEvent.GAME_OVER,{
                     "score":this._board.myScore,
                     "result":xml.@r,
                     "oppScore":this._board.oppScore
                  }));
               }
         }
      }
   }
}

