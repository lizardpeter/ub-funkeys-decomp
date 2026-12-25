package com.mockingbirdgames.funkeysapp.view.controls
{
   import com.mockingbirdgames.controls.ResourceThumbnail;
   import com.mockingbirdgames.document.Resource;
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
   import mx.containers.Box;
   import mx.core.UIComponentDescriptor;
   import mx.core.mx_internal;
   import mx.styles.*;
   
   use namespace mx_internal;
   
   public class ObjectTile extends Box implements IBindingClient
   {
      
      private static var _watcherSetupUtil:IWatcherSetupUtil;
      
      public var _ObjectTile_ResourceThumbnail1:ResourceThumbnail;
      
      mx_internal var _bindingsByDestination:Object = {};
      
      mx_internal var _bindings:Array = [];
      
      private var _documentDescriptor_:UIComponentDescriptor = new UIComponentDescriptor({
         "type":Box,
         "propertiesFactory":function():Object
         {
            return {
               "width":60,
               "height":60,
               "childDescriptors":[new UIComponentDescriptor({
                  "type":ResourceThumbnail,
                  "id":"_ObjectTile_ResourceThumbnail1",
                  "propertiesFactory":function():Object
                  {
                     return {
                        "width":54,
                        "height":58
                     };
                  }
               })]
            };
         }
      });
      
      mx_internal var _bindingsBeginWithWord:Object = {};
      
      mx_internal var _watchers:Array = [];
      
      public function ObjectTile()
      {
         super();
         mx_internal::_document = this;
         if(!this.styleDeclaration)
         {
            this.styleDeclaration = new CSSStyleDeclaration();
         }
         this.styleDeclaration.defaultFactory = function():void
         {
            this.horizontalAlign = "center";
            this.verticalAlign = "middle";
            this.paddingLeft = 0;
            this.paddingRight = 0;
            this.paddingTop = 0;
            this.paddingBottom = 0;
         };
         this.width = 60;
         this.height = 60;
         this.mouseChildren = false;
         this.mouseEnabled = true;
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil) : void
      {
         ObjectTile._watcherSetupUtil = param1;
      }
      
      private function _ObjectTile_bindingExprs() : void
      {
         var _loc1_:* = undefined;
         _loc1_ = data as Resource;
      }
      
      override public function initialize() : void
      {
         var bindings:Array;
         var watchers:Array;
         var i:uint;
         var target:ObjectTile = null;
         var watcherSetupUtilClass:Object = null;
         mx_internal::setDocumentDescriptor(_documentDescriptor_);
         bindings = _ObjectTile_bindingsSetup();
         watchers = [];
         target = this;
         if(_watcherSetupUtil == null)
         {
            watcherSetupUtilClass = getDefinitionByName("_com_mockingbirdgames_funkeysapp_view_controls_ObjectTileWatcherSetupUtil");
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
      
      private function _ObjectTile_bindingsSetup() : Array
      {
         var binding:Binding = null;
         var result:Array = [];
         binding = new Binding(this,function():Resource
         {
            return data as Resource;
         },function(param1:Resource):void
         {
            _ObjectTile_ResourceThumbnail1.resource = param1;
         },"_ObjectTile_ResourceThumbnail1.resource");
         result[0] = binding;
         return result;
      }
   }
}

