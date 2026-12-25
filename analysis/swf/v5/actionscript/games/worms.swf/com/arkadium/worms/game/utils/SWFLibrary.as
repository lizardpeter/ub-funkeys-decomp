package com.arkadium.worms.game.utils
{
   import flash.display.Loader;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.net.URLRequest;
   
   public class SWFLibrary extends EventDispatcher
   {
      
      private static var _url:String;
      
      private static var _loader:Loader;
      
      private static var _completeFunction:Function;
      
      private static var _swfFile:String;
      
      public function SWFLibrary()
      {
         super();
         throw new Error("Error: SWFLibrary instantiation failed!");
      }
      
      public static function load(param1:String, param2:String, param3:Function) : void
      {
         _url = param1;
         _swfFile = param2;
         _completeFunction = param3;
         _loader = new Loader();
         _loader.contentLoaderInfo.addEventListener(Event.COMPLETE,onLoaded,false,0,true);
         _loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,onError,false,0,true);
         _loader.load(new URLRequest(param1 + _swfFile));
      }
      
      private static function onError(param1:IOErrorEvent) : void
      {
         throw ArgumentError("SWFLibrary :: can\'t load skin from " + _url + _swfFile);
      }
      
      private static function getSymbolClass(param1:String) : Class
      {
         return _loader.contentLoaderInfo.applicationDomain.getDefinition(param1) as Class;
      }
      
      private static function onLoaded(param1:Event) : void
      {
         _completeFunction.call(null);
      }
      
      public static function getNewInstanceOf(param1:String) : Object
      {
         var _loc2_:Class = getSymbolClass(param1);
         return new _loc2_();
      }
   }
}

