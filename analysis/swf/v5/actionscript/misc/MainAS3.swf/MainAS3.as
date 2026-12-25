package
{
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.system.Capabilities;
   
   [SWF(width="800",height="600",backgroundColor="#ffffff",frameRate="30")]
   public class MainAS3 extends MovieClip
   {
      
      public var PATH_ITEMS:String;
      
      public var Comm:CCommunicatorAS3;
      
      public var LOC:String;
      
      private var wrapperScreenId:String;
      
      public var MsgMng:CMessageMngAS3;
      
      public var PATH_GAME:String;
      
      public var PATH_MISC:String;
      
      private var game:*;
      
      public function MainAS3()
      {
         super();
         init();
      }
      
      private function init() : void
      {
         CLogger.trace("MainAS3 init " + Capabilities.playerType);
         Comm = new CCommunicatorAS3(this);
         Comm.getStaticData();
         MsgMng = new CMessageMngAS3(this);
      }
      
      public function getId() : String
      {
         return wrapperScreenId;
      }
      
      private function onGameContainerLoaded(param1:Event) : void
      {
         Comm.sendScreenLoaded();
         game = param1.target.content;
         this.addChild(game);
         game.init(this);
      }
      
      public function setId(param1:String) : void
      {
         wrapperScreenId = param1;
      }
      
      private function loadGameContainer() : void
      {
         var _loc1_:Loader = null;
         _loc1_ = new Loader();
         _loc1_.contentLoaderInfo.addEventListener(Event.COMPLETE,onGameContainerLoaded,false,0,true);
         _loc1_.load(new URLRequest("../games/gameAS3.swf"));
      }
      
      public function gameTransit(param1:XML) : void
      {
         game.parseAS2Commands(param1);
      }
      
      public function setStaticData(param1:XML) : void
      {
         PATH_GAME = param1.@pathgame;
         PATH_ITEMS = param1.@pathitems;
         PATH_MISC = param1.@pathmisc;
         LOC = param1.@isloc;
         loadGameContainer();
      }
      
      public function gameSetData(param1:XML) : void
      {
         game.setData(param1);
      }
   }
}

