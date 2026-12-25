package com.mockingbirdgames.document
{
   import com.mockingbirdgames.engine.AssetService;
   import flash.display.BitmapData;
   import mx.events.PropertyChangeEvent;
   
   public class SpriteResource extends Resource
   {
      
      private var loadingAsset:Boolean = false;
      
      private var _bitmapData:BitmapData;
      
      private var _468410124frameHeight:int = 0;
      
      private var _278237095frameWidth:int = 0;
      
      private var _545057773frameRate:Number = NaN;
      
      private var _896505829source:String = "";
      
      private var _1202440718originX:Number = NaN;
      
      private var _314070383animations:Object = {"":0};
      
      private var _859824076numFrames:int = 0;
      
      private var _343554161collisionShape:CollisionShape = null;
      
      private var _1202440717originY:Number = NaN;
      
      public function SpriteResource()
      {
         super();
      }
      
      [Bindable(event="propertyChange")]
      public function set bitmapData(param1:BitmapData) : void
      {
         var _loc2_:Object = this.bitmapData;
         if(_loc2_ !== param1)
         {
            this._1743837831bitmapData = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bitmapData",_loc2_,param1));
         }
      }
      
      override public function writeToXml(param1:XML) : void
      {
         var _loc2_:Array = null;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:XML = null;
         var _loc6_:XML = null;
         super.writeToXml(param1);
         param1.source = source ? source : "";
         param1.numFrames = numFrames;
         param1.frameWidth = frameWidth;
         param1.frameHeight = frameHeight;
         param1.frameRate = isNaN(frameRate) ? 0 : frameRate;
         param1.originX = originX;
         param1.originY = originY;
         if(animations)
         {
            _loc2_ = [];
            for(_loc3_ in animations)
            {
               _loc4_ = int(animations[_loc3_]);
               if(_loc2_[_loc4_])
               {
                  _loc2_[_loc4_] += " " + _loc3_;
               }
               else
               {
                  _loc2_[_loc4_] = _loc3_;
               }
            }
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               if(_loc2_[_loc4_])
               {
                  _loc5_ = <animation index={_loc4_}>{_loc2_[_loc4_]}</animation>;
                  param1.appendChild(_loc5_);
               }
               _loc4_++;
            }
         }
         if(collisionShape)
         {
            _loc6_ = <collisionShape/>;
            collisionShape.writeToXml(_loc6_);
            param1.appendChild(_loc6_);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get collisionShape() : CollisionShape
      {
         return this._343554161collisionShape;
      }
      
      public function get numAnimations() : int
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         var _loc1_:Array = [];
         for(_loc2_ in animations)
         {
            _loc3_ = int(animations[_loc2_]);
            if(!_loc1_[_loc3_])
            {
               _loc1_[_loc3_] = _loc3_;
            }
         }
         return _loc1_.length;
      }
      
      override public function readFromXml(param1:XML) : void
      {
         var _loc2_:XML = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         super.readFromXml(param1);
         if("source" in param1)
         {
            source = param1.source[0];
         }
         else if("@source" in param1)
         {
            source = param1.@source;
         }
         if("numFrames" in param1)
         {
            numFrames = Number(param1.numFrames[0]);
         }
         else if("@numFrames" in param1)
         {
            numFrames = Number(param1.@numFrames);
         }
         if("frameWidth" in param1)
         {
            frameWidth = Number(param1.frameWidth[0]);
         }
         else if("@frameWidth" in param1)
         {
            frameWidth = Number(param1.@frameWidth);
         }
         if("frameHeight" in param1)
         {
            frameHeight = Number(param1.frameHeight[0]);
         }
         else if("@frameHeight" in param1)
         {
            frameHeight = Number(param1.@frameHeight);
         }
         if("frameRate" in param1)
         {
            frameRate = Number(param1.frameRate[0]);
         }
         else if("@frameRate" in param1)
         {
            frameRate = Number(param1.@frameRate);
         }
         if("originX" in param1)
         {
            originX = Number(param1.originX[0]);
         }
         else if("@originX" in param1)
         {
            originX = Number(param1.@originX);
         }
         if("originY" in param1)
         {
            originY = Number(param1.originY[0]);
         }
         else if("@originY" in param1)
         {
            originY = Number(param1.@originY);
         }
         if("animation" in param1)
         {
            for each(_loc2_ in param1.animation)
            {
               _loc3_ = _loc2_.toString().split(" ");
               _loc4_ = Number(_loc2_.@index);
               for each(_loc5_ in _loc3_)
               {
                  animations[_loc5_] = _loc4_;
               }
            }
         }
         if("collisionShape" in param1)
         {
            collisionShape = new CollisionShape();
            collisionShape.readFromXml(XML(param1.collisionShape[0]));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get source() : String
      {
         return this._896505829source;
      }
      
      public function set numFrames(param1:int) : void
      {
         var _loc2_:Object = this._859824076numFrames;
         if(_loc2_ !== param1)
         {
            this._859824076numFrames = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"numFrames",_loc2_,param1));
         }
      }
      
      public function set collisionShape(param1:CollisionShape) : void
      {
         var _loc2_:Object = this._343554161collisionShape;
         if(_loc2_ !== param1)
         {
            this._343554161collisionShape = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"collisionShape",_loc2_,param1));
         }
      }
      
      public function loadAsset() : void
      {
         if(Boolean(source) && !loadingAsset)
         {
            loadingAsset = true;
            AssetService.instance.loadBitmapData(source,handleAssetSuccess,handleAssetFault);
         }
      }
      
      public function set frameWidth(param1:int) : void
      {
         var _loc2_:Object = this._278237095frameWidth;
         if(_loc2_ !== param1)
         {
            this._278237095frameWidth = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"frameWidth",_loc2_,param1));
         }
      }
      
      public function set source(param1:String) : void
      {
         var _loc2_:Object = this._896505829source;
         if(_loc2_ !== param1)
         {
            this._896505829source = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"source",_loc2_,param1));
         }
      }
      
      private function handleAssetSuccess(param1:BitmapData) : void
      {
         bitmapData = param1;
         loadingAsset = false;
      }
      
      [Bindable(event="propertyChange")]
      public function get numFrames() : int
      {
         return this._859824076numFrames;
      }
      
      [Bindable(event="propertyChange")]
      public function get frameWidth() : int
      {
         return this._278237095frameWidth;
      }
      
      public function set animations(param1:Object) : void
      {
         var _loc2_:Object = this._314070383animations;
         if(_loc2_ !== param1)
         {
            this._314070383animations = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"animations",_loc2_,param1));
         }
      }
      
      public function set originY(param1:Number) : void
      {
         var _loc2_:Object = this._1202440717originY;
         if(_loc2_ !== param1)
         {
            this._1202440717originY = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"originY",_loc2_,param1));
         }
      }
      
      public function set frameHeight(param1:int) : void
      {
         var _loc2_:Object = this._468410124frameHeight;
         if(_loc2_ !== param1)
         {
            this._468410124frameHeight = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"frameHeight",_loc2_,param1));
         }
      }
      
      private function handleAssetFault(param1:String) : void
      {
         bitmapData = null;
         loadingAsset = false;
      }
      
      public function set originX(param1:Number) : void
      {
         var _loc2_:Object = this._1202440718originX;
         if(_loc2_ !== param1)
         {
            this._1202440718originX = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"originX",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get frameRate() : Number
      {
         return this._545057773frameRate;
      }
      
      private function set _1743837831bitmapData(param1:BitmapData) : void
      {
         _bitmapData = param1;
         if(param1 == null)
         {
            return;
         }
         if(frameWidth == 0 && frameHeight == 0)
         {
            if(numFrames == 0)
            {
               numFrames = 1;
            }
            frameWidth = _bitmapData.width / numFrames;
            frameHeight = _bitmapData.height / numAnimations;
         }
         else if(numFrames == 0)
         {
            numFrames = _bitmapData.width / frameWidth;
         }
         if(isNaN(frameRate))
         {
            frameRate = numFrames;
         }
         if(isNaN(originX))
         {
            originX = frameWidth / 2;
         }
         if(isNaN(originY))
         {
            originY = frameHeight / 2;
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get animations() : Object
      {
         return this._314070383animations;
      }
      
      [Bindable(event="propertyChange")]
      public function get originX() : Number
      {
         return this._1202440718originX;
      }
      
      [Bindable(event="propertyChange")]
      public function get originY() : Number
      {
         return this._1202440717originY;
      }
      
      [Bindable(event="propertyChange")]
      public function get frameHeight() : int
      {
         return this._468410124frameHeight;
      }
      
      override public function clone() : Object
      {
         var _loc1_:SpriteResource = new SpriteResource();
         var _loc2_:XML = <sprite/>;
         writeToXml(_loc2_);
         _loc1_.readFromXml(_loc2_);
         return _loc1_;
      }
      
      public function get bitmapData() : BitmapData
      {
         if(_bitmapData)
         {
            return _bitmapData;
         }
         loadAsset();
         return null;
      }
      
      public function set frameRate(param1:Number) : void
      {
         var _loc2_:Object = this._545057773frameRate;
         if(_loc2_ !== param1)
         {
            this._545057773frameRate = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"frameRate",_loc2_,param1));
         }
      }
   }
}

