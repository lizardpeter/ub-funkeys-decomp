package com.mockingbirdgames.document
{
   import com.mockingbirdgames.engine.AssetService;
   import flash.display.BitmapData;
   import mx.events.PropertyChangeEvent;
   
   public class BackgroundResource extends Resource
   {
      
      private var _source:String;
      
      private var _1743837831bitmapData:BitmapData;
      
      public function BackgroundResource()
      {
         super();
      }
      
      public function get source() : String
      {
         return _source;
      }
      
      public function loadAsset() : void
      {
         if(source)
         {
            AssetService.instance.loadBitmapData(source,handleAssetSuccess,handleAssetFault);
         }
      }
      
      private function set _896505829source(param1:String) : void
      {
         _source = param1;
         loadAsset();
      }
      
      public function set bitmapData(param1:BitmapData) : void
      {
         var _loc2_:Object = this._1743837831bitmapData;
         if(_loc2_ !== param1)
         {
            this._1743837831bitmapData = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bitmapData",_loc2_,param1));
         }
      }
      
      override public function clone() : Object
      {
         var _loc1_:BackgroundResource = new BackgroundResource();
         var _loc2_:XML = <background/>;
         writeToXml(_loc2_);
         _loc1_.readFromXml(_loc2_);
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function set source(param1:String) : void
      {
         var _loc2_:Object = this.source;
         if(_loc2_ !== param1)
         {
            this._896505829source = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"source",_loc2_,param1));
         }
      }
      
      override public function readFromXml(param1:XML) : void
      {
         super.readFromXml(param1);
         if("source" in param1)
         {
            source = param1.source[0];
         }
         else if("@source" in param1)
         {
            source = param1.@source;
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bitmapData() : BitmapData
      {
         return this._1743837831bitmapData;
      }
      
      private function handleAssetFault(param1:String) : void
      {
         bitmapData = null;
      }
      
      private function handleAssetSuccess(param1:BitmapData) : void
      {
         bitmapData = param1;
      }
      
      override public function writeToXml(param1:XML) : void
      {
         super.writeToXml(param1);
         if(source)
         {
            param1.source = source;
         }
      }
   }
}

