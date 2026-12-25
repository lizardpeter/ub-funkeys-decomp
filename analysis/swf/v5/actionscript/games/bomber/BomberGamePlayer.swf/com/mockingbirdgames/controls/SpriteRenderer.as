package com.mockingbirdgames.controls
{
   import com.mockingbirdgames.document.SpriteResource;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import flash.utils.getTimer;
   import mx.events.PropertyChangeEvent;
   
   public class SpriteRenderer extends Sprite
   {
      
      private var lastTime:int = 0;
      
      private var _currentAnimationIndex:int = 0;
      
      private var _animations:Object = {"":0};
      
      private var _spriteResource:SpriteResource;
      
      private var bitmap:Bitmap;
      
      private var _frameHeight:int;
      
      private var _numFrames:int;
      
      public var playbackSpeed:Number = 1;
      
      private var _frameRate:Number;
      
      private var _currentAnimation:String = "";
      
      private var _playhead:Number = 0;
      
      private var _frameWidth:int;
      
      public function SpriteRenderer()
      {
         super();
         bitmap = new Bitmap();
         addChild(bitmap);
         addEventListener(Event.ENTER_FRAME,handleEnterFrame,false,0,true);
      }
      
      public function get spriteResource() : SpriteResource
      {
         return _spriteResource;
      }
      
      public function get currentAnimationIndex() : int
      {
         return _currentAnimationIndex;
      }
      
      public function get currentAnimation() : String
      {
         return _currentAnimation;
      }
      
      public function get currentFrame() : int
      {
         return Math.floor(playhead);
      }
      
      public function get playhead() : Number
      {
         return _playhead;
      }
      
      public function set currentAnimationIndex(param1:int) : void
      {
         _currentAnimationIndex = param1;
         update();
      }
      
      public function set currentAnimation(param1:String) : void
      {
         _currentAnimation = param1;
         currentAnimationIndex = animations[currentAnimation];
      }
      
      public function set numFrames(param1:int) : void
      {
         _numFrames = param1;
         if(currentFrame >= _numFrames)
         {
            currentFrame = _numFrames - 1;
         }
      }
      
      public function set playhead(param1:Number) : void
      {
         _playhead = param1;
         var _loc2_:Boolean = false;
         if(Math.abs(_playhead) >= numFrames)
         {
            _loc2_ = true;
         }
         _playhead %= numFrames;
         if(_playhead < 0)
         {
            _playhead += numFrames;
         }
         update();
      }
      
      public function get numAnimations() : int
      {
         return Boolean(bitmap) && Boolean(bitmap.bitmapData) ? int(bitmap.bitmapData.height / frameHeight) : 1;
      }
      
      public function set frameWidth(param1:int) : void
      {
         _frameWidth = param1;
         update();
      }
      
      private function handleEnterFrame(param1:Event) : void
      {
         var _loc2_:int = getTimer();
         if(lastTime == 0)
         {
            lastTime = _loc2_;
         }
         var _loc3_:Number = (_loc2_ - lastTime) / 1000;
         lastTime = _loc2_;
         playhead += frameRate * playbackSpeed * _loc3_;
      }
      
      public function set filmstripBitmap(param1:BitmapData) : void
      {
         bitmap.bitmapData = param1;
         bitmap.smoothing = true;
         update();
      }
      
      private function update() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(bitmap.bitmapData)
         {
            _loc1_ = currentFrame * frameWidth;
            _loc2_ = currentAnimationIndex * frameHeight;
            bitmap.scrollRect = new Rectangle(_loc1_,_loc2_,frameWidth,frameHeight);
         }
         else
         {
            bitmap.scrollRect = null;
         }
      }
      
      public function get numFrames() : int
      {
         return _numFrames;
      }
      
      public function refreshFromResource() : void
      {
         if(spriteResource)
         {
            filmstripBitmap = spriteResource.bitmapData;
            frameWidth = spriteResource.frameWidth;
            frameHeight = spriteResource.frameHeight;
            frameRate = spriteResource.frameRate;
            numFrames = spriteResource.numFrames;
            originX = spriteResource.originX;
            originY = spriteResource.originY;
            animations = spriteResource.animations;
         }
         else
         {
            filmstripBitmap = null;
         }
      }
      
      public function get frameWidth() : int
      {
         return _frameWidth;
      }
      
      public function set frameRate(param1:Number) : void
      {
         _frameRate = param1;
      }
      
      private function handleResourcePropertyChange(param1:PropertyChangeEvent) : void
      {
         if(param1.property == "frameWidth")
         {
            frameWidth = spriteResource.frameWidth;
         }
         else if(param1.property == "frameHeight")
         {
            frameHeight = spriteResource.frameHeight;
         }
         else if(param1.property == "frameRate")
         {
            frameRate = spriteResource.frameRate;
         }
         else if(param1.property == "numFrames")
         {
            numFrames = spriteResource.numFrames;
         }
         else if(param1.property == "originX")
         {
            originX = spriteResource.originX;
         }
         else if(param1.property == "originY")
         {
            originY = spriteResource.originY;
         }
         else if(param1.property == "animations")
         {
            animations = spriteResource.animations;
         }
         else if(param1.property == "bitmapData")
         {
            filmstripBitmap = spriteResource.bitmapData;
         }
      }
      
      public function set animations(param1:Object) : void
      {
         _animations = param1;
         update();
      }
      
      public function get filmstripBitmap() : BitmapData
      {
         return bitmap.bitmapData;
      }
      
      public function set originX(param1:Number) : void
      {
         bitmap.x = -param1;
      }
      
      public function set currentFrame(param1:int) : void
      {
         playhead = param1;
      }
      
      public function set spriteResource(param1:SpriteResource) : void
      {
         if(_spriteResource != param1)
         {
            if(_spriteResource)
            {
               _spriteResource.removeEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleResourcePropertyChange);
            }
            _spriteResource = param1;
            if(_spriteResource)
            {
               _spriteResource.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleResourcePropertyChange);
            }
            refreshFromResource();
         }
      }
      
      public function set frameHeight(param1:int) : void
      {
         _frameHeight = param1;
         update();
      }
      
      public function get originX() : Number
      {
         return -bitmap.x;
      }
      
      public function get frameRate() : Number
      {
         return isNaN(_frameRate) ? 0 : _frameRate;
      }
      
      public function set originY(param1:Number) : void
      {
         bitmap.y = -param1;
      }
      
      public function get animations() : Object
      {
         return _animations;
      }
      
      public function get originY() : Number
      {
         return -bitmap.y;
      }
      
      public function get frameHeight() : int
      {
         return _frameHeight;
      }
   }
}

