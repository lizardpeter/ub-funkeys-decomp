package com.mockingbirdgames.views
{
   import com.mockingbirdgames.document.SpriteResource;
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.RenderEvent;
   import com.mockingbirdgames.events.SpriteEvent;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import mx.events.PropertyChangeEvent;
   import mx.utils.NameUtil;
   
   public class SpriteView extends Sprite
   {
      
      public var foregroundDecorations:Sprite;
      
      private var sceneManager:SceneManager;
      
      private var _animations:Object = {"":0};
      
      private var _spriteResource:SpriteResource;
      
      private var bitmap:Bitmap;
      
      private var _frameHeight:int;
      
      public var backgroundDecorations:Sprite;
      
      private var _showDecorations:Boolean = true;
      
      private var _numFrames:int;
      
      public var playbackSpeed:Number = 1;
      
      private var _frameRate:Number;
      
      private var _frameWidth:int;
      
      private var _currentAnimation:String = "";
      
      private var _playhead:Number = 0;
      
      public function SpriteView(param1:SceneManager)
      {
         super();
         name = NameUtil.createUniqueName(this);
         backgroundDecorations = new Sprite();
         addChild(backgroundDecorations);
         bitmap = new Bitmap();
         addChild(bitmap);
         foregroundDecorations = new Sprite();
         addChild(foregroundDecorations);
         this.sceneManager = param1;
         param1.addEventListener(RenderEvent.RENDER,handleRenderEvent,false,0,true);
      }
      
      public function get showDecorations() : Boolean
      {
         return _showDecorations;
      }
      
      public function get currentAnimation() : String
      {
         return _currentAnimation;
      }
      
      public function set showDecorations(param1:Boolean) : void
      {
         _showDecorations = param1;
         foregroundDecorations.visible = _showDecorations;
         backgroundDecorations.visible = _showDecorations;
      }
      
      public function get playhead() : Number
      {
         return _playhead;
      }
      
      public function set currentAnimation(param1:String) : void
      {
         _currentAnimation = param1;
         updateView();
      }
      
      public function set numFrames(param1:int) : void
      {
         _numFrames = param1;
         if(currentFrame >= _numFrames)
         {
            currentFrame = _numFrames - 1;
         }
      }
      
      private function updateView() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(bitmap.bitmapData)
         {
            _loc1_ = currentFrame * frameWidth;
            _loc2_ = int(animations[currentAnimation]);
            _loc3_ = _loc2_ * frameHeight;
            bitmap.scrollRect = new Rectangle(_loc1_,_loc3_,frameWidth,frameHeight);
         }
         else
         {
            bitmap.scrollRect = null;
         }
      }
      
      public function dispose() : void
      {
      }
      
      public function get spriteResource() : SpriteResource
      {
         return _spriteResource;
      }
      
      private function refreshViewFromResource() : void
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
         if(_loc2_)
         {
            dispatchEvent(new SpriteEvent(SpriteEvent.ANIMATION_LOOPED));
         }
         updateView();
      }
      
      public function set frameWidth(param1:int) : void
      {
         _frameWidth = param1;
         updateView();
      }
      
      public function set filmstripBitmap(param1:BitmapData) : void
      {
         bitmap.bitmapData = param1;
         bitmap.smoothing = true;
         updateView();
      }
      
      public function get numFrames() : int
      {
         return _numFrames;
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
      
      private function handleRenderEvent(param1:RenderEvent) : void
      {
         playhead += frameRate * playbackSpeed * param1.deltaTime;
      }
      
      public function set animations(param1:Object) : void
      {
         _animations = param1;
         updateView();
      }
      
      public function get filmstripBitmap() : BitmapData
      {
         return bitmap.bitmapData;
      }
      
      public function set originX(param1:Number) : void
      {
         bitmap.x = -param1 * bitmap.scaleX;
      }
      
      public function set originY(param1:Number) : void
      {
         bitmap.y = -param1 * bitmap.scaleY;
      }
      
      public function set currentFrame(param1:int) : void
      {
         playhead = param1;
      }
      
      public function get frameRate() : Number
      {
         return _frameRate;
      }
      
      public function set frameHeight(param1:int) : void
      {
         _frameHeight = param1;
         updateView();
      }
      
      public function get originX() : Number
      {
         return -bitmap.x / bitmap.scaleX;
      }
      
      public function get originY() : Number
      {
         return -bitmap.y / bitmap.scaleY;
      }
      
      public function get frameHeight() : int
      {
         return _frameHeight;
      }
      
      public function get animations() : Object
      {
         return _animations;
      }
      
      public function get currentFrame() : int
      {
         return Math.floor(playhead);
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
               _spriteResource.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleResourcePropertyChange,false,0,true);
            }
            refreshViewFromResource();
         }
      }
   }
}

