package com.mockingbirdgames.document
{
   import com.mockingbirdgames.engine.AssetService;
   import flash.media.Sound;
   import mx.events.PropertyChangeEvent;
   
   public class SoundResource extends Resource
   {
      
      private var _source:String = "";
      
      private var _sound:Sound;
      
      public function SoundResource()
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
            AssetService.instance.loadSound(source,handleAssetSuccess,handleAssetFault);
         }
      }
      
      private function set _896505829source(param1:String) : void
      {
         _source = param1;
         loadAsset();
      }
      
      public function get sound() : Sound
      {
         return _sound;
      }
      
      override public function clone() : Object
      {
         var _loc1_:SoundResource = new SoundResource();
         var _loc2_:XML = <sound/>;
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
      
      private function handleAssetFault(param1:String) : void
      {
         _sound = null;
      }
      
      private function handleAssetSuccess(param1:Sound) : void
      {
         _sound = param1;
      }
      
      override public function writeToXml(param1:XML) : void
      {
         super.writeToXml(param1);
         if(source)
         {
            param1.source = source;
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
   }
}

