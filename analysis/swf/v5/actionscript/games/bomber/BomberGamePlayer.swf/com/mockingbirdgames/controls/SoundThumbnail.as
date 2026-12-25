package com.mockingbirdgames.controls
{
   import com.mockingbirdgames.document.SoundResource;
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
   import mx.controls.Image;
   import mx.core.UIComponentDescriptor;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.styles.*;
   
   use namespace mx_internal;
   
   public class SoundThumbnail extends Canvas implements IBindingClient
   {
      
      private static var _watcherSetupUtil:IWatcherSetupUtil;
      
      mx_internal var _bindingsByDestination:Object = {};
      
      mx_internal var _bindingsBeginWithWord:Object = {};
      
      mx_internal var _watchers:Array = [];
      
      private var _341064690resource:SoundResource;
      
      private var _embed_mxml__assets_sound_thumbnail_png_1188994325:Class = SoundThumbnail__embed_mxml__assets_sound_thumbnail_png_1188994325;
      
      private var previewSoundChannel:SoundChannel;
      
      mx_internal var _bindings:Array = [];
      
      private var _1736983259thumbImage:Image;
      
      private var _documentDescriptor_:UIComponentDescriptor = new UIComponentDescriptor({
         "type":Canvas,
         "propertiesFactory":function():Object
         {
            return {
               "width":64,
               "height":64,
               "childDescriptors":[new UIComponentDescriptor({
                  "type":Image,
                  "id":"thumbImage",
                  "events":{"updateComplete":"__thumbImage_updateComplete"},
                  "propertiesFactory":function():Object
                  {
                     return {
                        "source":_embed_mxml__assets_sound_thumbnail_png_1188994325,
                        "scaleContent":true
                     };
                  }
               })]
            };
         }
      });
      
      public function SoundThumbnail()
      {
         super();
         mx_internal::_document = this;
         this.width = 64;
         this.height = 64;
         this.mouseChildren = false;
         this.addEventListener("rollOver",___SoundThumbnail_Canvas1_rollOver);
         this.addEventListener("rollOut",___SoundThumbnail_Canvas1_rollOut);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil) : void
      {
         SoundThumbnail._watcherSetupUtil = param1;
      }
      
      public function ___SoundThumbnail_Canvas1_rollOut(param1:MouseEvent) : void
      {
         stopSound();
      }
      
      private function startSound() : void
      {
         stopSound();
         if(Boolean(resource) && Boolean(resource.sound))
         {
            previewSoundChannel = resource.sound.play();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get resource() : SoundResource
      {
         return this._341064690resource;
      }
      
      override public function initialize() : void
      {
         var bindings:Array;
         var watchers:Array;
         var i:uint;
         var target:SoundThumbnail = null;
         var watcherSetupUtilClass:Object = null;
         mx_internal::setDocumentDescriptor(_documentDescriptor_);
         bindings = _SoundThumbnail_bindingsSetup();
         watchers = [];
         target = this;
         if(_watcherSetupUtil == null)
         {
            watcherSetupUtilClass = getDefinitionByName("_com_mockingbirdgames_controls_SoundThumbnailWatcherSetupUtil");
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
      
      public function set thumbImage(param1:Image) : void
      {
         var _loc2_:Object = this._1736983259thumbImage;
         if(_loc2_ !== param1)
         {
            this._1736983259thumbImage = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"thumbImage",_loc2_,param1));
         }
      }
      
      private function _SoundThumbnail_bindingExprs() : void
      {
         var _loc1_:* = undefined;
         _loc1_ = width;
         _loc1_ = height;
      }
      
      public function ___SoundThumbnail_Canvas1_rollOver(param1:MouseEvent) : void
      {
         startSound();
      }
      
      public function __thumbImage_updateComplete(param1:FlexEvent) : void
      {
         if(thumbImage.content)
         {
            Bitmap(thumbImage.content).smoothing = true;
         }
      }
      
      private function stopSound() : void
      {
         if(previewSoundChannel)
         {
            previewSoundChannel.stop();
         }
         previewSoundChannel = null;
      }
      
      private function _SoundThumbnail_bindingsSetup() : Array
      {
         var binding:Binding = null;
         var result:Array = [];
         binding = new Binding(this,function():Number
         {
            return width;
         },function(param1:Number):void
         {
            thumbImage.width = param1;
         },"thumbImage.width");
         result[0] = binding;
         binding = new Binding(this,function():Number
         {
            return height;
         },function(param1:Number):void
         {
            thumbImage.height = param1;
         },"thumbImage.height");
         result[1] = binding;
         return result;
      }
      
      [Bindable(event="propertyChange")]
      public function get thumbImage() : Image
      {
         return this._1736983259thumbImage;
      }
      
      public function set resource(param1:SoundResource) : void
      {
         var _loc2_:Object = this._341064690resource;
         if(_loc2_ !== param1)
         {
            this._341064690resource = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"resource",_loc2_,param1));
         }
      }
   }
}

