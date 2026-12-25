package com.mockingbirdgames.controls
{
   import com.mockingbirdgames.document.BehaviorResource;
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
   import mx.controls.Text;
   import mx.core.UIComponentDescriptor;
   import mx.core.mx_internal;
   import mx.effects.Fade;
   import mx.events.PropertyChangeEvent;
   import mx.styles.*;
   
   use namespace mx_internal;
   
   public class BehaviorThumbnail extends Canvas implements IBindingClient
   {
      
      private static var _watcherSetupUtil:IWatcherSetupUtil;
      
      private var _1282133823fadeIn:Fade;
      
      private var _1840576088nameText:Text;
      
      private var _1085752283assetsBaseUrl:String = "";
      
      mx_internal var _bindingsByDestination:Object = {};
      
      mx_internal var _bindingsBeginWithWord:Object = {};
      
      mx_internal var _watchers:Array = [];
      
      private var _341064690resource:BehaviorResource;
      
      private var _1091436750fadeOut:Fade;
      
      private var toolTipTimer:Timer;
      
      mx_internal var _bindings:Array = [];
      
      private var _documentDescriptor_:UIComponentDescriptor = new UIComponentDescriptor({
         "type":Canvas,
         "propertiesFactory":function():Object
         {
            return {
               "width":64,
               "height":64,
               "childDescriptors":[new UIComponentDescriptor({
                  "type":Image,
                  "id":"_BehaviorThumbnail_Image1",
                  "stylesFactory":function():void
                  {
                     this.horizontalCenter = "0";
                     this.verticalCenter = "0";
                  }
               }),new UIComponentDescriptor({
                  "type":Text,
                  "id":"nameText",
                  "stylesFactory":function():void
                  {
                     this.horizontalCenter = "0";
                     this.verticalCenter = "0";
                     this.color = 16777215;
                     this.fontSize = 8;
                     this.textAlign = "center";
                  },
                  "propertiesFactory":function():Object
                  {
                     return {
                        "selectable":false,
                        "percentWidth":100,
                        "visible":false
                     };
                  }
               })]
            };
         }
      });
      
      public var _BehaviorThumbnail_Image1:Image;
      
      public function BehaviorThumbnail()
      {
         super();
         mx_internal::_document = this;
         this.width = 64;
         this.height = 64;
         this.mouseChildren = false;
         _BehaviorThumbnail_Fade1_i();
         _BehaviorThumbnail_Fade2_i();
         this.addEventListener("rollOver",___BehaviorThumbnail_Canvas1_rollOver);
         this.addEventListener("rollOut",___BehaviorThumbnail_Canvas1_rollOut);
         this.addEventListener("mouseMove",___BehaviorThumbnail_Canvas1_mouseMove);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil) : void
      {
         BehaviorThumbnail._watcherSetupUtil = param1;
      }
      
      private function hideToolTip() : void
      {
         if(toolTipTimer)
         {
            toolTipTimer.stop();
         }
         toolTipTimer = null;
         nameText.visible = false;
         Mouse.show();
      }
      
      [Bindable(event="propertyChange")]
      public function get fadeIn() : Fade
      {
         return this._1282133823fadeIn;
      }
      
      public function set fadeIn(param1:Fade) : void
      {
         var _loc2_:Object = this._1282133823fadeIn;
         if(_loc2_ !== param1)
         {
            this._1282133823fadeIn = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"fadeIn",_loc2_,param1));
         }
      }
      
      public function ___BehaviorThumbnail_Canvas1_mouseMove(param1:MouseEvent) : void
      {
         Mouse.show();
      }
      
      override public function initialize() : void
      {
         var bindings:Array;
         var watchers:Array;
         var i:uint;
         var target:BehaviorThumbnail = null;
         var watcherSetupUtilClass:Object = null;
         mx_internal::setDocumentDescriptor(_documentDescriptor_);
         bindings = _BehaviorThumbnail_bindingsSetup();
         watchers = [];
         target = this;
         if(_watcherSetupUtil == null)
         {
            watcherSetupUtilClass = getDefinitionByName("_com_mockingbirdgames_controls_BehaviorThumbnailWatcherSetupUtil");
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
      
      private function _BehaviorThumbnail_bindingExprs() : void
      {
         var _loc1_:* = undefined;
         _loc1_ = assetsBaseUrl + resource.thumbSource;
         _loc1_ = width;
         _loc1_ = height;
         _loc1_ = resource.label;
         _loc1_ = [new DropShadowFilter(1)];
         _loc1_ = fadeIn;
         _loc1_ = fadeOut;
      }
      
      public function ___BehaviorThumbnail_Canvas1_rollOut(param1:MouseEvent) : void
      {
         hideToolTip();
      }
      
      private function _BehaviorThumbnail_Fade1_i() : Fade
      {
         var _loc1_:Fade = new Fade();
         fadeIn = _loc1_;
         return _loc1_;
      }
      
      private function _BehaviorThumbnail_Fade2_i() : Fade
      {
         var _loc1_:Fade = new Fade();
         fadeOut = _loc1_;
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get nameText() : Text
      {
         return this._1840576088nameText;
      }
      
      public function set resource(param1:BehaviorResource) : void
      {
         var _loc2_:Object = this._341064690resource;
         if(_loc2_ !== param1)
         {
            this._341064690resource = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"resource",_loc2_,param1));
         }
      }
      
      public function set fadeOut(param1:Fade) : void
      {
         var _loc2_:Object = this._1091436750fadeOut;
         if(_loc2_ !== param1)
         {
            this._1091436750fadeOut = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"fadeOut",_loc2_,param1));
         }
      }
      
      private function showToolTip() : void
      {
         toolTipTimer = new Timer(500,1);
         toolTipTimer.addEventListener(TimerEvent.TIMER,handleTimer,false,0,true);
         toolTipTimer.start();
      }
      
      [Bindable(event="propertyChange")]
      public function get assetsBaseUrl() : String
      {
         return this._1085752283assetsBaseUrl;
      }
      
      private function _BehaviorThumbnail_bindingsSetup() : Array
      {
         var binding:Binding = null;
         var result:Array = [];
         binding = new Binding(this,function():Object
         {
            return assetsBaseUrl + resource.thumbSource;
         },function(param1:Object):void
         {
            _BehaviorThumbnail_Image1.source = param1;
         },"_BehaviorThumbnail_Image1.source");
         result[0] = binding;
         binding = new Binding(this,function():Number
         {
            return width;
         },function(param1:Number):void
         {
            _BehaviorThumbnail_Image1.width = param1;
         },"_BehaviorThumbnail_Image1.width");
         result[1] = binding;
         binding = new Binding(this,function():Number
         {
            return height;
         },function(param1:Number):void
         {
            _BehaviorThumbnail_Image1.height = param1;
         },"_BehaviorThumbnail_Image1.height");
         result[2] = binding;
         binding = new Binding(this,function():String
         {
            var _loc1_:* = resource.label;
            return _loc1_ == undefined ? null : String(_loc1_);
         },function(param1:String):void
         {
            nameText.text = param1;
         },"nameText.text");
         result[3] = binding;
         binding = new Binding(this,function():Array
         {
            return [new DropShadowFilter(1)];
         },function(param1:Array):void
         {
            nameText.filters = param1;
         },"nameText.filters");
         result[4] = binding;
         binding = new Binding(this,function():*
         {
            return fadeIn;
         },function(param1:*):void
         {
            nameText.setStyle("showEffect",param1);
         },"nameText.showEffect");
         result[5] = binding;
         binding = new Binding(this,function():*
         {
            return fadeOut;
         },function(param1:*):void
         {
            nameText.setStyle("hideEffect",param1);
         },"nameText.hideEffect");
         result[6] = binding;
         return result;
      }
      
      public function set assetsBaseUrl(param1:String) : void
      {
         var _loc2_:Object = this._1085752283assetsBaseUrl;
         if(_loc2_ !== param1)
         {
            this._1085752283assetsBaseUrl = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"assetsBaseUrl",_loc2_,param1));
         }
      }
      
      public function set nameText(param1:Text) : void
      {
         var _loc2_:Object = this._1840576088nameText;
         if(_loc2_ !== param1)
         {
            this._1840576088nameText = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"nameText",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get resource() : BehaviorResource
      {
         return this._341064690resource;
      }
      
      [Bindable(event="propertyChange")]
      public function get fadeOut() : Fade
      {
         return this._1091436750fadeOut;
      }
      
      public function ___BehaviorThumbnail_Canvas1_rollOver(param1:MouseEvent) : void
      {
         showToolTip();
      }
      
      private function handleTimer(param1:TimerEvent) : void
      {
         nameText.visible = true;
         Mouse.hide();
         toolTipTimer = null;
      }
   }
}

