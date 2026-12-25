package com.mockingbirdgames.controls
{
   import com.mockingbirdgames.document.TextResource;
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
   import mx.controls.Text;
   import mx.core.UIComponentDescriptor;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.styles.*;
   
   use namespace mx_internal;
   
   public class TextThumbnail extends Canvas implements IBindingClient
   {
      
      private static var _watcherSetupUtil:IWatcherSetupUtil;
      
      mx_internal var _bindingsBeginWithWord:Object = {};
      
      public var _TextThumbnail_Text1:Text;
      
      mx_internal var _bindings:Array = [];
      
      mx_internal var _bindingsByDestination:Object = {};
      
      private var _documentDescriptor_:UIComponentDescriptor = new UIComponentDescriptor({
         "type":Canvas,
         "propertiesFactory":function():Object
         {
            return {
               "width":64,
               "height":64,
               "childDescriptors":[new UIComponentDescriptor({
                  "type":Text,
                  "id":"_TextThumbnail_Text1",
                  "stylesFactory":function():void
                  {
                     this.horizontalCenter = "0";
                     this.verticalCenter = "0";
                     this.fontFamily = "Arial";
                     this.textAlign = "center";
                  },
                  "propertiesFactory":function():Object
                  {
                     return {
                        "percentWidth":100,
                        "selectable":false
                     };
                  }
               })]
            };
         }
      });
      
      mx_internal var _watchers:Array = [];
      
      private var _341064690resource:TextResource;
      
      public function TextThumbnail()
      {
         super();
         mx_internal::_document = this;
         this.width = 64;
         this.height = 64;
         this.mouseChildren = false;
         this.horizontalScrollPolicy = "off";
         this.verticalScrollPolicy = "off";
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil) : void
      {
         TextThumbnail._watcherSetupUtil = param1;
      }
      
      public function set resource(param1:TextResource) : void
      {
         var _loc2_:Object = this._341064690resource;
         if(_loc2_ !== param1)
         {
            this._341064690resource = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"resource",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get resource() : TextResource
      {
         return this._341064690resource;
      }
      
      override public function initialize() : void
      {
         var bindings:Array;
         var watchers:Array;
         var i:uint;
         var target:TextThumbnail = null;
         var watcherSetupUtilClass:Object = null;
         mx_internal::setDocumentDescriptor(_documentDescriptor_);
         bindings = _TextThumbnail_bindingsSetup();
         watchers = [];
         target = this;
         if(_watcherSetupUtil == null)
         {
            watcherSetupUtilClass = getDefinitionByName("_com_mockingbirdgames_controls_TextThumbnailWatcherSetupUtil");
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
      
      private function _TextThumbnail_bindingExprs() : void
      {
         var _loc1_:* = undefined;
         _loc1_ = resource ? resource.message : "DROP\nTEXT\nHERE";
         _loc1_ = resource ? resource.color : 16777215;
         _loc1_ = resource ? (resource.bold ? "bold" : "normal") : "bold";
         _loc1_ = resource ? (resource.italic ? "italic" : "normal") : "normal";
         _loc1_ = resource ? (resource.underline ? "underline" : "none") : "none";
         _loc1_ = resource ? 10 : 12;
         _loc1_ = [new DropShadowFilter(1,45,0,0.5)];
      }
      
      private function _TextThumbnail_bindingsSetup() : Array
      {
         var binding:Binding = null;
         var result:Array = [];
         binding = new Binding(this,function():String
         {
            var _loc1_:* = resource ? resource.message : "DROP\nTEXT\nHERE";
            return _loc1_ == undefined ? null : String(_loc1_);
         },function(param1:String):void
         {
            _TextThumbnail_Text1.text = param1;
         },"_TextThumbnail_Text1.text");
         result[0] = binding;
         binding = new Binding(this,function():uint
         {
            return resource ? resource.color : 16777215;
         },function(param1:uint):void
         {
            _TextThumbnail_Text1.setStyle("color",param1);
         },"_TextThumbnail_Text1.color");
         result[1] = binding;
         binding = new Binding(this,function():String
         {
            var _loc1_:* = resource ? (resource.bold ? "bold" : "normal") : "bold";
            return _loc1_ == undefined ? null : String(_loc1_);
         },function(param1:String):void
         {
            _TextThumbnail_Text1.setStyle("fontWeight",param1);
         },"_TextThumbnail_Text1.fontWeight");
         result[2] = binding;
         binding = new Binding(this,function():String
         {
            var _loc1_:* = resource ? (resource.italic ? "italic" : "normal") : "normal";
            return _loc1_ == undefined ? null : String(_loc1_);
         },function(param1:String):void
         {
            _TextThumbnail_Text1.setStyle("fontStyle",param1);
         },"_TextThumbnail_Text1.fontStyle");
         result[3] = binding;
         binding = new Binding(this,function():String
         {
            var _loc1_:* = resource ? (resource.underline ? "underline" : "none") : "none";
            return _loc1_ == undefined ? null : String(_loc1_);
         },function(param1:String):void
         {
            _TextThumbnail_Text1.setStyle("textDecoration",param1);
         },"_TextThumbnail_Text1.textDecoration");
         result[4] = binding;
         binding = new Binding(this,function():Number
         {
            return resource ? 10 : 12;
         },function(param1:Number):void
         {
            _TextThumbnail_Text1.setStyle("fontSize",param1);
         },"_TextThumbnail_Text1.fontSize");
         result[5] = binding;
         binding = new Binding(this,function():Array
         {
            return [new DropShadowFilter(1,45,0,0.5)];
         },function(param1:Array):void
         {
            _TextThumbnail_Text1.filters = param1;
         },"_TextThumbnail_Text1.filters");
         result[6] = binding;
         return result;
      }
   }
}

