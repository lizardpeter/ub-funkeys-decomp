package
{
   import flash.display.*;
   import flash.events.*;
   import flash.net.*;
   
   public class MainAS3 extends MovieClip
   {
      
      public var MsgMng:CMessageMngAS3;
      
      public var PATH_MISC:String;
      
      public var PATH_GAME:String;
      
      public var PATH_ITEMS:String;
      
      public var UG:String;
      
      private var wrapperScreenId:String;
      
      public var LOC:String;
      
      private var leaveRadica:*;
      
      public var Comm:CCommunicatorAS3;
      
      private var game:*;
      
      public function MainAS3()
      {
         super();
         init();
      }
      
      public function gameTransit(param1:XML) : void
      {
         game.parseAS2Commands(param1);
      }
      
      private function onLeaveNoClick(param1:MouseEvent) : void
      {
         removeChild(leaveRadica);
      }
      
      private function init() : void
      {
         Comm = new CCommunicatorAS3(this);
         MsgMng = new CMessageMngAS3(this);
         Comm.getStaticData();
         MsgMng.getMessageById("quit_game");
         MsgMng.getMessageById("label_yes");
         MsgMng.getMessageById("label_no");
      }
      
      public function getId() : String
      {
         return wrapperScreenId;
      }
      
      public function setId(param1:String) : void
      {
         wrapperScreenId = param1;
      }
      
      private function onLeaveYesClick(param1:MouseEvent) : void
      {
         Comm.sendLeaveRadica();
      }
      
      private function setLabelForMe(param1:SimpleButton, param2:String) : void
      {
         var _loc3_:* = new labelUp_mc();
         var _loc4_:* = new labelOver_mc();
         var _loc5_:* = new labelDown_mc();
         MsgMng.getMessageById(param2,_loc3_._txt);
         MsgMng.getMessageById(param2,_loc4_._txt);
         MsgMng.getMessageById(param2,_loc5_._txt);
         param1.overState = _loc4_;
         param1.upState = _loc3_;
         param1.downState = _loc5_;
      }
      
      private function loadGameContainer() : void
      {
         var _loc1_:String = UG == "1" ? "games/gameUG.swf" : "games/gameAS3.swf";
         var _loc2_:Loader = new Loader();
         _loc2_.contentLoaderInfo.addEventListener(Event.COMPLETE,onGameContainerLoaded,false,0,true);
         _loc2_.load(new URLRequest(_loc1_));
      }
      
      private function onGameContainerLoaded(param1:Event) : void
      {
         Comm.sendScreenLoaded();
         game = param1.target.content;
         this.addChild(game);
         game.init(this);
      }
      
      public function setStaticData(param1:XML) : void
      {
         PATH_GAME = param1.@pathgame;
         PATH_ITEMS = param1.@pathitems;
         PATH_MISC = param1.@pathmisc;
         LOC = param1.@isloc;
         UG = param1.@isug;
         loadGameContainer();
      }
      
      public function showLeaveRadica() : void
      {
         leaveRadica = new closePopup_mc();
         addChild(leaveRadica);
         MsgMng.getMessageById("quit_game",leaveRadica.msg_txt);
         setLabelForMe(leaveRadica.yes_btn,"label_yes");
         setLabelForMe(leaveRadica.no_btn,"label_no");
         leaveRadica.yes_btn.addEventListener(MouseEvent.CLICK,onLeaveYesClick);
         leaveRadica.no_btn.addEventListener(MouseEvent.CLICK,onLeaveNoClick);
         leaveRadica.ok_btn.visible = false;
      }
   }
}

