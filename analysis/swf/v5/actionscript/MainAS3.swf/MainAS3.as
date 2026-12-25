package
{
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   
   [SWF(width="800",height="600",backgroundColor="#000000",frameRate="30")]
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
         this.init();
      }
      
      public function gameTransit(param1:XML) : void
      {
         this.game.parseAS2Commands(param1);
      }
      
      private function onLeaveNoClick(param1:MouseEvent) : void
      {
         removeChild(this.leaveRadica);
      }
      
      private function init() : void
      {
         this.Comm = new CCommunicatorAS3(this);
         this.MsgMng = new CMessageMngAS3(this);
         this.Comm.getStaticData();
         CLogger.trace("MAIN AS3!");
         this.MsgMng.getMessageById("quit_game");
         this.MsgMng.getMessageById("label_yes");
         this.MsgMng.getMessageById("label_no");
      }
      
      public function getId() : String
      {
         return this.wrapperScreenId;
      }
      
      public function setId(param1:String) : void
      {
         this.wrapperScreenId = param1;
      }
      
      private function onLeaveYesClick(param1:MouseEvent) : void
      {
         this.Comm.sendLeaveRadica();
      }
      
      private function setLabelForMe(param1:SimpleButton, param2:String) : void
      {
         var _loc3_:* = new labelUp_mc();
         var _loc4_:* = new labelOver_mc();
         var _loc5_:* = new labelDown_mc();
         this.MsgMng.getMessageById(param2,_loc3_._txt);
         this.MsgMng.getMessageById(param2,_loc4_._txt);
         this.MsgMng.getMessageById(param2,_loc5_._txt);
         param1.overState = _loc4_;
         param1.upState = _loc3_;
         param1.downState = _loc5_;
      }
      
      private function loadGameContainer() : void
      {
         var _loc1_:String = this.UG == "1" ? "games/gameUG.swf" : "games/gameAS3.swf";
         var _loc2_:Loader = new Loader();
         _loc2_.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onGameContainerLoaded,false,0,true);
         _loc2_.load(new URLRequest(_loc1_));
      }
      
      private function onGameContainerLoaded(param1:Event) : void
      {
         this.Comm.sendScreenLoaded();
         this.game = param1.target.content;
         this.addChild(this.game);
         this.game.init(this);
      }
      
      public function setStaticData(param1:XML) : void
      {
         this.PATH_GAME = param1.@pathgame;
         this.PATH_ITEMS = param1.@pathitems;
         this.PATH_MISC = param1.@pathmisc;
         this.LOC = param1.@isloc;
         this.UG = param1.@isug;
         this.loadGameContainer();
      }
      
      public function showLeaveRadica() : void
      {
         this.leaveRadica = new closePopup_mc();
         addChild(this.leaveRadica);
         this.MsgMng.getMessageById("quit_game",this.leaveRadica.msg_txt);
         this.setLabelForMe(this.leaveRadica.yes_btn,"label_yes");
         this.setLabelForMe(this.leaveRadica.no_btn,"label_no");
         this.leaveRadica.yes_btn.addEventListener(MouseEvent.CLICK,this.onLeaveYesClick);
         this.leaveRadica.no_btn.addEventListener(MouseEvent.CLICK,this.onLeaveNoClick);
         this.leaveRadica.ok_btn.visible = false;
         this.leaveRadica.close_btn.visible = false;
      }
   }
}

