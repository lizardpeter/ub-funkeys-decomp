package com.mockingbirdgames.funkeysapp.view.controls
{
   import com.mockingbirdgames.controls.GameWindow;
   import com.mockingbirdgames.views.InstanceView;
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
   import mx.collections.ArrayCollection;
   import mx.containers.Box;
   import mx.containers.Canvas;
   import mx.containers.HBox;
   import mx.controls.Image;
   import mx.controls.Label;
   import mx.controls.Spacer;
   import mx.core.Repeater;
   import mx.core.UIComponentDescriptor;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.styles.*;
   
   use namespace mx_internal;
   
   public class GameWindowHud extends Box implements IBindingClient
   {
      
      private static var _watcherSetupUtil:IWatcherSetupUtil;
      
      mx_internal static var _GameWindowHud_StylesInit_done:Boolean = false;
      
      public var _GameWindowHud_Repeater1:Repeater;
      
      public var gameWindow:GameWindow;
      
      private var _embed_mxml__assets_hit_point_png_1924890896:Class = GameWindowHud__embed_mxml__assets_hit_point_png_1924890896;
      
      mx_internal var _bindingsByDestination:Object = {};
      
      mx_internal var _bindingsBeginWithWord:Object = {};
      
      private var hitPoints:ArrayCollection = new ArrayCollection();
      
      mx_internal var _watchers:Array = [];
      
      private var _1749495341livesLabel:Label;
      
      private var _1565760386scoreLabel:Label;
      
      public var _GameWindowHud_HBox1:HBox;
      
      public var _GameWindowHud_HBox2:HBox;
      
      mx_internal var _bindings:Array = [];
      
      private var _documentDescriptor_:UIComponentDescriptor = new UIComponentDescriptor({
         "type":Box,
         "propertiesFactory":function():Object
         {
            return {"childDescriptors":[new UIComponentDescriptor({
               "type":HBox,
               "id":"_GameWindowHud_HBox1",
               "stylesFactory":function():void
               {
                  this.horizontalAlign = "center";
                  this.verticalAlign = "middle";
               },
               "propertiesFactory":function():Object
               {
                  return {
                     "styleName":"boxes",
                     "percentWidth":100,
                     "childDescriptors":[new UIComponentDescriptor({
                        "type":Canvas,
                        "propertiesFactory":function():Object
                        {
                           return {
                              "width":16,
                              "height":16,
                              "styleName":"lifeIcon"
                           };
                        }
                     }),new UIComponentDescriptor({
                        "type":Label,
                        "id":"livesLabel",
                        "propertiesFactory":function():Object
                        {
                           return {"styleName":"labels"};
                        }
                     }),new UIComponentDescriptor({
                        "type":Spacer,
                        "propertiesFactory":function():Object
                        {
                           return {"percentWidth":100};
                        }
                     }),new UIComponentDescriptor({
                        "type":HBox,
                        "id":"_GameWindowHud_HBox2",
                        "stylesFactory":function():void
                        {
                           this.horizontalAlign = "center";
                           this.verticalAlign = "middle";
                        },
                        "propertiesFactory":function():Object
                        {
                           return {
                              "width":64,
                              "childDescriptors":[new UIComponentDescriptor({
                                 "type":Repeater,
                                 "id":"_GameWindowHud_Repeater1",
                                 "propertiesFactory":function():Object
                                 {
                                    return {"childDescriptors":[new UIComponentDescriptor({
                                       "type":Image,
                                       "propertiesFactory":function():Object
                                       {
                                          return {"source":_embed_mxml__assets_hit_point_png_1924890896};
                                       }
                                    })]};
                                 }
                              })]
                           };
                        }
                     }),new UIComponentDescriptor({
                        "type":Spacer,
                        "propertiesFactory":function():Object
                        {
                           return {"percentWidth":100};
                        }
                     }),new UIComponentDescriptor({
                        "type":Canvas,
                        "propertiesFactory":function():Object
                        {
                           return {
                              "width":16,
                              "height":16,
                              "styleName":"scoreIcon"
                           };
                        }
                     }),new UIComponentDescriptor({
                        "type":Label,
                        "id":"scoreLabel",
                        "propertiesFactory":function():Object
                        {
                           return {"styleName":"labels"};
                        }
                     }),new UIComponentDescriptor({
                        "type":Spacer,
                        "propertiesFactory":function():Object
                        {
                           return {"percentWidth":100};
                        }
                     }),new UIComponentDescriptor({
                        "type":Canvas,
                        "propertiesFactory":function():Object
                        {
                           return {
                              "width":16,
                              "height":16,
                              "styleName":"clockIcon"
                           };
                        }
                     }),new UIComponentDescriptor({
                        "type":Label,
                        "id":"timeLabel",
                        "propertiesFactory":function():Object
                        {
                           return {"styleName":"labels"};
                        }
                     })]
                  };
               }
            })]};
         }
      });
      
      private var _18543655timeLabel:Label;
      
      public function GameWindowHud()
      {
         super();
         mx_internal::_document = this;
         mx_internal::_GameWindowHud_StylesInit();
         this.addEventListener("enterFrame",___GameWindowHud_Box1_enterFrame);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil) : void
      {
         GameWindowHud._watcherSetupUtil = param1;
      }
      
      public function ___GameWindowHud_Box1_enterFrame(param1:Event) : void
      {
         updateHud();
      }
      
      private function _GameWindowHud_bindingsSetup() : Array
      {
         var binding:Binding = null;
         var result:Array = [];
         binding = new Binding(this,function():Array
         {
            return [new DropShadowFilter(2,90,0,0.5,8,8)];
         },function(param1:Array):void
         {
            _GameWindowHud_HBox1.filters = param1;
         },"_GameWindowHud_HBox1.filters");
         result[0] = binding;
         binding = new Binding(this,function():Object
         {
            return hitPoints;
         },function(param1:Object):void
         {
            _GameWindowHud_Repeater1.dataProvider = param1;
         },"_GameWindowHud_Repeater1.dataProvider");
         result[1] = binding;
         return result;
      }
      
      private function _GameWindowHud_bindingExprs() : void
      {
         var _loc1_:* = undefined;
         _loc1_ = [new DropShadowFilter(2,90,0,0.5,8,8)];
         _loc1_ = hitPoints;
      }
      
      public function set scoreLabel(param1:Label) : void
      {
         var _loc2_:Object = this._1565760386scoreLabel;
         if(_loc2_ !== param1)
         {
            this._1565760386scoreLabel = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scoreLabel",_loc2_,param1));
         }
      }
      
      override public function initialize() : void
      {
         var bindings:Array;
         var watchers:Array;
         var i:uint;
         var target:GameWindowHud = null;
         var watcherSetupUtilClass:Object = null;
         mx_internal::setDocumentDescriptor(_documentDescriptor_);
         bindings = _GameWindowHud_bindingsSetup();
         watchers = [];
         target = this;
         if(_watcherSetupUtil == null)
         {
            watcherSetupUtilClass = getDefinitionByName("_com_mockingbirdgames_funkeysapp_view_controls_GameWindowHudWatcherSetupUtil");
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
      
      public function set timeLabel(param1:Label) : void
      {
         var _loc2_:Object = this._18543655timeLabel;
         if(_loc2_ !== param1)
         {
            this._18543655timeLabel = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timeLabel",_loc2_,param1));
         }
      }
      
      mx_internal function _GameWindowHud_StylesInit() : void
      {
         var style:CSSStyleDeclaration = null;
         var effects:Array = null;
         if(mx_internal::_GameWindowHud_StylesInit_done)
         {
            return;
         }
         mx_internal::_GameWindowHud_StylesInit_done = true;
         style = StyleManager.getStyleDeclaration(".labels");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".labels",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.textAlign = "center";
               this.fontWeight = "bold";
            };
         }
         style = StyleManager.getStyleDeclaration(".boxes");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".boxes",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.paddingTop = 10;
               this.paddingLeft = 10;
               this.paddingRight = 10;
               this.paddingBottom = 10;
            };
         }
      }
      
      public function set livesLabel(param1:Label) : void
      {
         var _loc2_:Object = this._1749495341livesLabel;
         if(_loc2_ !== param1)
         {
            this._1749495341livesLabel = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"livesLabel",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get timeLabel() : Label
      {
         return this._18543655timeLabel;
      }
      
      [Bindable(event="propertyChange")]
      public function get scoreLabel() : Label
      {
         return this._1565760386scoreLabel;
      }
      
      [Bindable(event="propertyChange")]
      public function get livesLabel() : Label
      {
         return this._1749495341livesLabel;
      }
      
      private function updateHud() : void
      {
         var _loc2_:InstanceView = null;
         var _loc3_:int = 0;
         if(!gameWindow)
         {
            return;
         }
         livesLabel.text = gameWindow.gameEngine.gameView.livesText.text;
         scoreLabel.text = gameWindow.gameEngine.gameView.scoreText.text;
         timeLabel.text = gameWindow.gameEngine.gameView.timeText.text;
         var _loc1_:int = 0;
         for each(_loc2_ in gameWindow.gameEngine.sceneManager.instanceViews)
         {
            if(_loc2_.playerFocus)
            {
               _loc1_ = _loc2_.health;
               break;
            }
         }
         if(hitPoints.length != _loc1_)
         {
            hitPoints.removeAll();
            _loc3_ = 0;
            while(_loc3_ < _loc1_)
            {
               hitPoints.addItem(null);
               _loc3_++;
            }
         }
      }
   }
}

