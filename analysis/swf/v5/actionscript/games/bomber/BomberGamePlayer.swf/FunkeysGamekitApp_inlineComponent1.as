package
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
   import mx.events.PropertyChangeEvent;
   import mx.styles.*;
   
   use namespace mx_internal;
   
   public class FunkeysGamekitApp_inlineComponent1 extends Box implements IBindingClient
   {
      
      private static var _watcherSetupUtil:IWatcherSetupUtil;
      
      mx_internal var _bindingsBeginWithWord:Object = {};
      
      mx_internal var _watchers:Array = [];
      
      mx_internal var _bindingsByDestination:Object = {};
      
      mx_internal var _bindings:Array = [];
      
      private var _documentDescriptor_:UIComponentDescriptor = new UIComponentDescriptor({
         "type":Box,
         "propertiesFactory":function():Object
         {
            return {
               "width":100,
               "height":75,
               "childDescriptors":[new UIComponentDescriptor({
                  "type":ResourceThumbnail,
                  "id":"_FunkeysGamekitApp_inlineComponent1_ResourceThumbnail1",
                  "propertiesFactory":function():Object
                  {
                     return {
                        "width":90,
                        "height":65
                     };
                  }
               })]
            };
         }
      });
      
      public var _FunkeysGamekitApp_inlineComponent1_ResourceThumbnail1:ResourceThumbnail;
      
      private var _88844982outerDocument:FunkeysGamekitApp;
      
      public function FunkeysGamekitApp_inlineComponent1()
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
         };
         this.width = 100;
         this.height = 75;
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil) : void
      {
         FunkeysGamekitApp_inlineComponent1._watcherSetupUtil = param1;
      }
      
      [Bindable(event="propertyChange")]
      public function get outerDocument() : FunkeysGamekitApp
      {
         return this._88844982outerDocument;
      }
      
      private function _FunkeysGamekitApp_inlineComponent1_bindingsSetup() : Array
      {
         var binding:Binding = null;
         var result:Array = [];
         binding = new Binding(this,function():Resource
         {
            return data as Resource;
         },function(param1:Resource):void
         {
            _FunkeysGamekitApp_inlineComponent1_ResourceThumbnail1.resource = param1;
         },"_FunkeysGamekitApp_inlineComponent1_ResourceThumbnail1.resource");
         result[0] = binding;
         return result;
      }
      
      override public function initialize() : void
      {
         var bindings:Array;
         var watchers:Array;
         var i:uint;
         var target:FunkeysGamekitApp_inlineComponent1 = null;
         var watcherSetupUtilClass:Object = null;
         mx_internal::setDocumentDescriptor(_documentDescriptor_);
         bindings = _FunkeysGamekitApp_inlineComponent1_bindingsSetup();
         watchers = [];
         target = this;
         if(_watcherSetupUtil == null)
         {
            watcherSetupUtilClass = getDefinitionByName("_FunkeysGamekitApp_inlineComponent1WatcherSetupUtil");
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
      
      public function set outerDocument(param1:FunkeysGamekitApp) : void
      {
         var _loc2_:Object = this._88844982outerDocument;
         if(_loc2_ !== param1)
         {
            this._88844982outerDocument = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"outerDocument",_loc2_,param1));
         }
      }
      
      private function _FunkeysGamekitApp_inlineComponent1_bindingExprs() : void
      {
         var _loc1_:* = undefined;
         _loc1_ = data as Resource;
      }
   }
}

