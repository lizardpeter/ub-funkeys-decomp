package com.mockingbirdgames.engine
{
   import flash.display.Bitmap;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.media.Sound;
   import flash.net.URLRequest;
   import flash.utils.Dictionary;
   import mx.events.PropertyChangeEvent;
   
   public class AssetService extends EventDispatcher
   {
      
      private static var _instance:AssetService;
      
      private var loadingUrls:Object = {};
      
      private var cachedAssets:Object = [];
      
      private var loadingDetails:Dictionary = new Dictionary();
      
      private var _332625698baseUrl:String = "";
      
      public function AssetService(param1:IEventDispatcher = null)
      {
         super(param1);
      }
      
      public static function get instance() : AssetService
      {
         if(!_instance)
         {
            _instance = new AssetService();
         }
         return _instance;
      }
      
      private function handleSoundComplete(param1:Event) : void
      {
         var _loc4_:Function = null;
         var _loc2_:Sound = Sound(param1.target);
         _loc2_.removeEventListener(Event.COMPLETE,handleSoundComplete);
         _loc2_.removeEventListener(IOErrorEvent.IO_ERROR,handleSoundIoError);
         var _loc3_:LoaderDetails = LoaderDetails(loadingDetails[_loc2_]);
         for each(_loc4_ in _loc3_.resultHandlers)
         {
            if(_loc4_ != null)
            {
               _loc4_(_loc2_);
            }
         }
         delete loadingDetails[_loc2_];
         delete loadingUrls[_loc3_.fullUrl];
         cachedAssets[_loc3_.fullUrl] = _loc2_;
         dispatchEvent(new Event("numPendingAssetsChanged"));
         dispatchEvent(new Event("numCachedAssetsChanged"));
      }
      
      private function handleSoundProgress(param1:ProgressEvent) : void
      {
         dispatchEvent(new Event("pendingBytesLoadedChanged"));
         dispatchEvent(new Event("pendingBytesTotalChanged"));
      }
      
      private function handleLoaderProgress(param1:ProgressEvent) : void
      {
         dispatchEvent(new Event("pendingBytesLoadedChanged"));
         dispatchEvent(new Event("pendingBytesTotalChanged"));
      }
      
      public function loadSound(param1:String, param2:Function, param3:Function = null) : void
      {
         var _loc5_:LoaderDetails = null;
         var _loc6_:URLRequest = null;
         var _loc7_:Sound = null;
         var _loc4_:String = baseUrl + param1;
         if(_loc4_ in cachedAssets)
         {
            param2(cachedAssets[_loc4_]);
            return;
         }
         if(_loc4_ in loadingUrls)
         {
            _loc5_ = LoaderDetails(loadingUrls[_loc4_]);
            _loc5_.resultHandlers.push(param2);
            _loc5_.faultHandlers.push(param3);
         }
         else
         {
            _loc6_ = new URLRequest(_loc4_);
            _loc7_ = new Sound();
            _loc7_.load(_loc6_);
            _loc7_.addEventListener(Event.COMPLETE,handleSoundComplete,false,0,true);
            _loc7_.addEventListener(IOErrorEvent.IO_ERROR,handleSoundIoError,false,0,true);
            _loc7_.addEventListener(ProgressEvent.PROGRESS,handleSoundProgress,false,0,true);
            _loc5_ = new LoaderDetails();
            _loc5_.fullUrl = _loc4_;
            _loc5_.loader = _loc7_;
            _loc5_.resultHandlers = [param2];
            _loc5_.faultHandlers = [param3];
            loadingDetails[_loc7_] = _loc5_;
            loadingUrls[_loc4_] = _loc5_;
            dispatchEvent(new Event("numPendingAssetsChanged"));
         }
      }
      
      [Bindable("numCachedAssetsChanged")]
      public function get numCachedAssets() : int
      {
         var _loc2_:Object = null;
         var _loc1_:int = 0;
         for each(_loc2_ in cachedAssets)
         {
            _loc1_++;
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get baseUrl() : String
      {
         return this._332625698baseUrl;
      }
      
      private function handleLoaderIoError(param1:IOErrorEvent) : void
      {
         var _loc4_:Function = null;
         var _loc2_:LoaderInfo = LoaderInfo(param1.target);
         _loc2_.removeEventListener(Event.COMPLETE,handleLoaderComplete);
         _loc2_.removeEventListener(IOErrorEvent.IO_ERROR,handleLoaderIoError);
         var _loc3_:LoaderDetails = LoaderDetails(loadingDetails[_loc2_]);
         for each(_loc4_ in _loc3_.faultHandlers)
         {
            if(_loc4_ != null)
            {
               _loc4_(param1.text);
            }
         }
         delete loadingDetails[_loc2_];
         delete loadingUrls[_loc3_.fullUrl];
         dispatchEvent(new Event("numPendingAssetsChanged"));
         trace("AssetService failed:",_loc2_.url,param1.text);
      }
      
      [Bindable("pendingBytesTotalChanged")]
      public function get pendingBytesTotal() : uint
      {
         var _loc2_:LoaderDetails = null;
         var _loc1_:uint = 0;
         for each(_loc2_ in loadingDetails)
         {
            if(_loc2_.loader is LoaderInfo)
            {
               _loc1_ += LoaderInfo(_loc2_.loader).bytesTotal;
            }
            else if(_loc2_.loader is Sound)
            {
               _loc1_ += Sound(_loc2_.loader).bytesTotal;
            }
         }
         return _loc1_;
      }
      
      [Bindable("numPendingAssetsChanged")]
      public function get numPendingAssets() : int
      {
         var _loc2_:Object = null;
         var _loc1_:int = 0;
         for each(_loc2_ in loadingDetails)
         {
            _loc1_++;
         }
         return _loc1_;
      }
      
      public function addAssetToCache(param1:String, param2:Object) : void
      {
         var _loc3_:String = baseUrl + param1;
         cachedAssets[_loc3_] = param2;
         dispatchEvent(new Event("numCachedAssetsChanged"));
      }
      
      [Bindable("pendingBytesLoadedChanged")]
      public function get pendingBytesLoaded() : uint
      {
         var _loc2_:LoaderDetails = null;
         var _loc1_:uint = 0;
         for each(_loc2_ in loadingDetails)
         {
            if(_loc2_.loader is LoaderInfo)
            {
               _loc1_ += LoaderInfo(_loc2_.loader).bytesLoaded;
            }
            else if(_loc2_.loader is Sound)
            {
               _loc1_ += Sound(_loc2_.loader).bytesLoaded;
            }
         }
         return _loc1_;
      }
      
      private function handleLoaderComplete(param1:Event) : void
      {
         var _loc4_:Function = null;
         var _loc2_:LoaderInfo = LoaderInfo(param1.target);
         _loc2_.removeEventListener(Event.COMPLETE,handleLoaderComplete);
         _loc2_.removeEventListener(IOErrorEvent.IO_ERROR,handleLoaderIoError);
         var _loc3_:LoaderDetails = LoaderDetails(loadingDetails[_loc2_]);
         for each(_loc4_ in _loc3_.resultHandlers)
         {
            if(_loc4_ != null)
            {
               _loc4_(Bitmap(_loc2_.content).bitmapData);
            }
         }
         delete loadingDetails[_loc2_];
         delete loadingUrls[_loc3_.fullUrl];
         cachedAssets[_loc3_.fullUrl] = Bitmap(_loc2_.content).bitmapData;
         dispatchEvent(new Event("numPendingAssetsChanged"));
         dispatchEvent(new Event("numCachedAssetsChanged"));
      }
      
      public function set baseUrl(param1:String) : void
      {
         var _loc2_:Object = this._332625698baseUrl;
         if(_loc2_ !== param1)
         {
            this._332625698baseUrl = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"baseUrl",_loc2_,param1));
         }
      }
      
      private function handleSoundIoError(param1:IOErrorEvent) : void
      {
         var _loc4_:Function = null;
         var _loc2_:Sound = Sound(param1.target);
         _loc2_.removeEventListener(Event.COMPLETE,handleSoundComplete);
         _loc2_.removeEventListener(IOErrorEvent.IO_ERROR,handleSoundIoError);
         var _loc3_:LoaderDetails = LoaderDetails(loadingDetails[_loc2_]);
         for each(_loc4_ in _loc3_.faultHandlers)
         {
            if(_loc4_ != null)
            {
               _loc4_(param1.text);
            }
         }
         delete loadingDetails[_loc2_];
         delete loadingUrls[_loc3_.fullUrl];
         dispatchEvent(new Event("numPendingAssetsChanged"));
         trace("AssetService failed:",_loc2_.url,param1.text);
      }
      
      public function loadBitmapData(param1:String, param2:Function, param3:Function = null) : void
      {
         var _loc5_:LoaderDetails = null;
         var _loc6_:URLRequest = null;
         var _loc7_:Loader = null;
         var _loc4_:String = baseUrl + param1;
         if(_loc4_ in cachedAssets)
         {
            param2(cachedAssets[_loc4_]);
            return;
         }
         if(_loc4_ in loadingUrls)
         {
            _loc5_ = LoaderDetails(loadingUrls[_loc4_]);
            _loc5_.resultHandlers.push(param2);
            _loc5_.faultHandlers.push(param3);
         }
         else
         {
            _loc6_ = new URLRequest(_loc4_);
            _loc7_ = new Loader();
            _loc7_.load(_loc6_);
            _loc7_.contentLoaderInfo.addEventListener(Event.COMPLETE,handleLoaderComplete,false,0,true);
            _loc7_.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,handleLoaderIoError,false,0,true);
            _loc7_.contentLoaderInfo.addEventListener(ProgressEvent.PROGRESS,handleLoaderProgress,false,0,true);
            _loc5_ = new LoaderDetails();
            _loc5_.fullUrl = _loc4_;
            _loc5_.loader = _loc7_.contentLoaderInfo;
            _loc5_.resultHandlers = [param2];
            _loc5_.faultHandlers = [param3];
            loadingDetails[_loc7_.contentLoaderInfo] = _loc5_;
            loadingUrls[_loc4_] = _loc5_;
            dispatchEvent(new Event("numPendingAssetsChanged"));
         }
      }
   }
}

class LoaderDetails
{
   
   public var fullUrl:String;
   
   public var loader:Object;
   
   public var resultHandlers:Array;
   
   public var faultHandlers:Array;
   
   public function LoaderDetails()
   {
      super();
   }
}
