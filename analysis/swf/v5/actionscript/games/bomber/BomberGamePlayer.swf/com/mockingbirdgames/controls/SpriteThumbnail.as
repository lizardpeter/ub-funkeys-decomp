package com.mockingbirdgames.controls
{
   import com.mockingbirdgames.document.ObjectResource;
   import com.mockingbirdgames.document.Resource;
   import com.mockingbirdgames.document.ResourceLibraryDocument;
   import com.mockingbirdgames.document.SpriteResource;
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.containers.Canvas;
   import mx.core.UIComponentDescriptor;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.styles.*;
   
   use namespace mx_internal;
   
   public class SpriteThumbnail extends Canvas implements IBindingClient
   {
      
      private static var _watcherSetupUtil:IWatcherSetupUtil;
      
      public static var resourceLibrary:ResourceLibraryDocument;
      
      private var bitmapData:BitmapData;
      
      private var scrollingRect:Rectangle = new Rectangle();
      
      private var _spriteResource:SpriteResource;
      
      mx_internal var _watchers:Array = [];
      
      private var bitmap:Bitmap;
      
      private var timer:Timer;
      
      mx_internal var _bindingsByDestination:Object = {};
      
      mx_internal var _bindingsBeginWithWord:Object = {};
      
      private var _currentAnimation:String = "";
      
      private var _resource:Resource;
      
      private var _playhead:Number = 0;
      
      mx_internal var _bindings:Array = [];
      
      private var _documentDescriptor_:UIComponentDescriptor = new UIComponentDescriptor({
         "type":Canvas,
         "propertiesFactory":function():Object
         {
            return {
               "width":64,
               "height":64,
               "childDescriptors":[new UIComponentDescriptor({
                  "type":Spinner,
                  "id":"spinner",
                  "propertiesFactory":function():Object
                  {
                     return {"visible":false};
                  }
               })]
            };
         }
      });
      
      private var _2004438503spinner:Spinner;
      
      public function SpriteThumbnail()
      {
         super();
         mx_internal::_document = this;
         this.width = 64;
         this.height = 64;
         this.mouseChildren = false;
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil) : void
      {
         SpriteThumbnail._watcherSetupUtil = param1;
      }
      
      public function get currentAnimation() : String
      {
         return _currentAnimation;
      }
      
      override public function set width(param1:Number) : void
      {
         super.width = param1;
         updateFrame();
      }
      
      public function get resource() : Resource
      {
         return _resource;
      }
      
      override public function initialize() : void
      {
         var bindings:Array;
         var watchers:Array;
         var i:uint;
         var target:SpriteThumbnail = null;
         var watcherSetupUtilClass:Object = null;
         mx_internal::setDocumentDescriptor(_documentDescriptor_);
         bindings = _SpriteThumbnail_bindingsSetup();
         watchers = [];
         target = this;
         if(_watcherSetupUtil == null)
         {
            watcherSetupUtilClass = getDefinitionByName("_com_mockingbirdgames_controls_SpriteThumbnailWatcherSetupUtil");
            watcherSetupUtilClass["init"](null);
         }
         _watcherSetupUtil.setup(this,function(param1:String):*
         {
            return target[param1];
         },bindings,watchers);
         i = 0;
         while(i < bindings.length)
         {
            Binding(bindings[i]).execute();
            i++;
         }
         mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
         mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
         super.initialize();
      }
      
      [Bindable(event="propertyChange")]
      public function get spinner() : Spinner
      {
         return this._2004438503spinner;
      }
      
      public function get playhead() : Number
      {
         return _playhead;
      }
      
      [Bindable(event="propertyChange")]
      public function set resource(param1:Resource) : void
      {
         var _loc2_:Object = this.resource;
         if(_loc2_ !== param1)
         {
            this._341064690resource = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"resource",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set currentAnimation(param1:String) : void
      {
         var _loc2_:Object = this.currentAnimation;
         if(_loc2_ !== param1)
         {
            this._2037606901currentAnimation = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"currentAnimation",_loc2_,param1));
         }
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         bitmap = new Bitmap();
         bitmap.filters = [new DropShadowFilter(1,45,0,0.5)];
         rawChildren.addChild(bitmap);
         timer = new Timer(1000 / 1);
         timer.addEventListener(TimerEvent.TIMER,timerHandler,false,0,true);
         addEventListener(Event.ENTER_FRAME,handleEnterFrame,false,0,true);
         setSpriteResource();
      }
      
      private function set _2037606901currentAnimation(param1:String) : void
      {
         _currentAnimation = param1;
         updateFrame();
      }
      
      [Bindable(event="propertyChange")]
      public function set playhead(param1:Number) : void
      {
         var _loc2_:Object = this.playhead;
         if(_loc2_ !== param1)
         {
            this._1879351060playhead = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"playhead",_loc2_,param1));
         }
      }
      
      private function updateFrame() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(bitmap == null || _spriteResource == null)
         {
            return;
         }
         if(bitmap.bitmapData != _spriteResource.bitmapData)
         {
            bitmap.bitmapData = _spriteResource.bitmapData;
            bitmap.smoothing = true;
         }
         if(bitmap.bitmapData)
         {
            spinner.visible = false;
            _loc1_ = Math.floor(playhead) * _spriteResource.frameWidth;
            _loc2_ = _spriteResource.animations[currentAnimation] * _spriteResource.frameHeight;
            scrollingRect.left = _loc1_;
            scrollingRect.top = _loc2_;
            scrollingRect.width = _spriteResource.frameWidth;
            scrollingRect.height = _spriteResource.frameHeight;
            bitmap.scrollRect = scrollingRect;
            bitmap.scaleX = bitmap.scaleY = Math.min(width / _spriteResource.frameWidth,height / _spriteResource.frameHeight,1);
            bitmap.x = (width - _spriteResource.frameWidth * bitmap.scaleX) / 2;
            bitmap.y = (height - _spriteResource.frameHeight * bitmap.scaleY) / 2;
         }
         else
         {
            bitmap.scrollRect = null;
            spinner.visible = resource != null;
         }
      }
      
      private function _SpriteThumbnail_bindingExprs() : void
      {
         var _loc1_:* = undefined;
         _loc1_ = width;
         _loc1_ = height;
      }
      
      public function set spinner(param1:Spinner) : void
      {
         var _loc2_:Object = this._2004438503spinner;
         if(_loc2_ !== param1)
         {
            this._2004438503spinner = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"spinner",_loc2_,param1));
         }
      }
      
      private function set _341064690resource(param1:Resource) : void
      {
         if(_resource)
         {
            _resource.removeEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleResourcePropertyChange);
         }
         _resource = param1;
         if(_resource)
         {
            _resource.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleResourcePropertyChange,false,0,true);
         }
         setSpriteResource();
      }
      
      private function handleEnterFrame(param1:Event) : void
      {
         updateFrame();
      }
      
      override public function set height(param1:Number) : void
      {
         super.height = param1;
         updateFrame();
      }
      
      private function _SpriteThumbnail_bindingsSetup() : Array
      {
         var binding:Binding = null;
         var result:Array = [];
         binding = new Binding(this,function():Number
         {
            return width;
         },function(param1:Number):void
         {
            spinner.width = param1;
         },"spinner.width");
         result[0] = binding;
         binding = new Binding(this,function():Number
         {
            return height;
         },function(param1:Number):void
         {
            spinner.height = param1;
         },"spinner.height");
         result[1] = binding;
         return result;
      }
      
      private function handleResourcePropertyChange(param1:PropertyChangeEvent) : void
      {
         setSpriteResource();
      }
      
      private function timerHandler(param1:TimerEvent) : void
      {
         var _loc3_:Number = playhead + 1;
         playhead = _loc3_;
      }
      
      private function getSpriteResource(param1:Resource) : SpriteResource
      {
         if(param1 is SpriteResource)
         {
            return SpriteResource(param1);
         }
         if(param1 is ObjectResource && Boolean(resourceLibrary))
         {
            return resourceLibrary.getSpriteResourceById(ObjectResource(param1).spriteResourceId);
         }
         return null;
      }
      
      private function set _1879351060playhead(param1:Number) : void
      {
         _playhead = param1;
         var _loc2_:Boolean = false;
         if(Math.abs(_playhead) >= _spriteResource.numFrames)
         {
            _loc2_ = true;
         }
         _playhead %= _spriteResource.numFrames;
         if(_playhead < 0)
         {
            _playhead += _spriteResource.numFrames;
         }
      }
      
      private function setSpriteResource() : void
      {
         if(bitmap == null)
         {
            return;
         }
         _spriteResource = getSpriteResource(_resource);
         if(Boolean(_spriteResource) && Boolean(_spriteResource.bitmapData))
         {
            bitmap.bitmapData = _spriteResource.bitmapData;
            bitmap.smoothing = true;
            updateFrame();
            timer.delay = 1000 / _spriteResource.frameRate;
            timer.start();
         }
         else
         {
            bitmap.bitmapData = null;
            timer.stop();
         }
      }
   }
}

