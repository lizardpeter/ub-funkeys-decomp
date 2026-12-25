package com.arkadium.worms.common
{
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.events.*;
   import flash.net.*;
   import flash.xml.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol244")]
   public class GDGGameEndModule extends MovieClip
   {
      
      public var _smcErrorDelay:MovieClip;
      
      public var _sFrameworkSetting:String;
      
      public var _smcGameendContainer:*;
      
      public var _sConfigFileName:String;
      
      public var _lLoader:Loader;
      
      public var _bEncrypted:Boolean;
      
      public var _nScore:Number;
      
      public var _fPlayAgain:Function;
      
      public function GDGGameEndModule()
      {
         super();
      }
      
      internal function clearGameEndModule() : *
      {
         if(_smcGameendContainer != null)
         {
            removeChild(_smcGameendContainer);
            _smcGameendContainer = null;
         }
      }
      
      public function showGameEnd(param1:Number) : *
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:Array = null;
         var _loc7_:Number = NaN;
         var _loc8_:URLLoader = null;
         _nScore = param1;
         if(_sFrameworkSetting == "stolen" || _sFrameworkSetting == "gamecenter")
         {
            FlashVars.getInstance().overWriteUndefinedVar("gameEndSubmitUrl","http://freeplay.gamedek.com/gameend.aspx");
            _loc2_ = FlashVars.getInstance().getData("gameEndSubmitUrl");
            _loc3_ = new Array();
            _loc3_ = _loc2_.split("/");
            if(_loc3_[0] != "http:")
            {
               _loc2_ = FlashVars.getInstance().getData("baseURL") + _loc2_;
            }
            _loc4_ = "?";
            _loc5_ = _loc2_;
            _loc6_ = new Array();
            _loc6_ = _loc5_.split("");
            _loc7_ = 0;
            while(_loc7_ < _loc6_.length)
            {
               if("?" == _loc6_[_loc7_])
               {
                  _loc4_ = "&";
               }
               _loc7_++;
            }
            _loc8_ = new URLLoader();
            _loc8_.addEventListener(Event.COMPLETE,onLoadGameEnd);
            _loc8_.load(new URLRequest(_loc2_ + "" + _loc4_ + "params=" + TEAEncryption.getInstance().encrypt("freePlayID=" + FlashVars.getInstance().getData("freeplayid") + "&score=" + param1 + "&timeStamp=" + FlashVars.getInstance().getData("timeStamp"))));
         }
         else if(_sFrameworkSetting == "config")
         {
            loadTheChosenGameEnd();
         }
         _smcErrorDelay.gotoAndPlay(1);
      }
      
      public function onInitialize(param1:Boolean, param2:String, param3:Function) : void
      {
         _bEncrypted = param1;
         _sConfigFileName = param2;
         _fPlayAgain = param3;
         if(_bEncrypted)
         {
            if(FlashVars.getInstance().getData("params") != null)
            {
               _sFrameworkSetting = "gamecenter";
            }
            else if(FlashVars.getInstance().getData("encryptedGameEndLoc") != null)
            {
               _sFrameworkSetting = "config";
               trace("got this dumb thing workig");
               TEAEncryption.getInstance().decryptAndParse(root,FlashVars.getInstance().getData("encryptedGameEndLoc"));
            }
            else
            {
               loadConfigFile(FlashVars.getInstance().getData("baseURL") + _sConfigFileName);
            }
         }
         else if(FlashVars.getInstance().getData("endURL") != null)
         {
            _sFrameworkSetting = "gamecenter";
         }
         else
         {
            loadConfigFile(FlashVars.getInstance().getData("baseURL") + _sConfigFileName);
         }
      }
      
      internal function onGameEndLoaded(param1:Event) : void
      {
         _smcErrorDelay.gotoAndStop(1);
         _lLoader.contentLoaderInfo.removeEventListener(Event.COMPLETE,onGameEndLoaded);
         _smcGameendContainer = new MovieClip();
         _smcGameendContainer = _lLoader.content;
         _smcGameendContainer.onInitialize(_nScore,playAgain,FlashVars.getInstance());
         addChild(_smcGameendContainer);
      }
      
      private function completeHandler(param1:Event) : void
      {
      }
      
      internal function loadTheChosenGameEnd() : *
      {
         var _loc5_:URLRequest = null;
         var _loc1_:Array = new Array();
         var _loc2_:String = FlashVars.getInstance().getData("endURL");
         var _loc3_:* = new Array();
         trace("w4rtwerwe " + _loc2_);
         _loc3_ = _loc2_.split("/");
         if(_loc3_[0] != "http:")
         {
            _loc2_ = FlashVars.getInstance().getData("baseURL") + _loc2_;
         }
         _loc1_ = _loc2_.split(".");
         var _loc4_:String = _loc1_[_loc1_.length - 1];
         if(_loc4_ == "aspx" || _loc4_ == "html")
         {
            navigateToURL(new URLRequest(_loc2_),"_self");
         }
         else
         {
            _lLoader = new Loader();
            _lLoader.contentLoaderInfo.addEventListener(Event.COMPLETE,onGameEndLoaded);
            _loc5_ = new URLRequest(_loc2_);
            _lLoader.load(_loc5_);
         }
      }
      
      private function errorHandler(param1:IOErrorEvent) : void
      {
         trace("Had problem loading the conifg File.");
         _sFrameworkSetting = "stolen";
      }
      
      internal function onLoadGameEnd(param1:Event) : *
      {
         var _loc2_:URLLoader = URLLoader(param1.target);
         var _loc3_:XML = new XML(_loc2_.data);
         trace(_loc3_);
         TEAEncryption.getInstance().decryptAndParse(root,_loc3_);
         FlashVars.getInstance().overWriteUndefinedVar("endURL",FlashVars.getInstance().getData("gameEndUrl"));
         trace(FlashVars.getInstance().getData("gameEndUrl"));
         loadTheChosenGameEnd();
      }
      
      public function loadConfigFile(param1:String) : *
      {
         var request:URLRequest;
         var sFileURL:String = param1;
         var loader:URLLoader = new URLLoader();
         loader.addEventListener(Event.COMPLETE,completeHandler);
         loader.addEventListener(IOErrorEvent.IO_ERROR,errorHandler);
         request = new URLRequest(sFileURL);
         try
         {
            loader.load(request);
         }
         catch(error:Error)
         {
            trace("Unable to load config file.");
            _sFrameworkSetting = "stolen";
         }
      }
      
      internal function playAgain() : *
      {
         clearGameEndModule();
         _fPlayAgain();
      }
   }
}

