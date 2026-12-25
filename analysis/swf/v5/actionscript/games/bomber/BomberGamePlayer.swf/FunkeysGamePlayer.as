package
{
   import com.mockingbirdgames.controls.GameWindow;
   import com.mockingbirdgames.document.SoundResource;
   import com.mockingbirdgames.funkeysapp.PlayerFacade;
   import com.mockingbirdgames.funkeysapp.view.controls.GameWindowHud;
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
   import mx.containers.VBox;
   import mx.containers.ViewStack;
   import mx.controls.Button;
   import mx.controls.Image;
   import mx.controls.ProgressBar;
   import mx.core.Application;
   import mx.core.UIComponentDescriptor;
   import mx.core.mx_internal;
   import mx.effects.Fade;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.styles.*;
   
   use namespace mx_internal;
   
   public class FunkeysGamePlayer extends Application implements IBindingClient
   {
      
      private static var _watcherSetupUtil:IWatcherSetupUtil;
      
      private static const PULSE_COLOR:uint = 16711680;
      
      private static const PULSE_ALPHA:Number = 0.5;
      
      private static const PULSE_MIN_SIZE:Number = 8;
      
      private static const PULSE_MAX_SIZE:Number = 32;
      
      private static const PULSE_SPEED:Number = 0.05;
      
      mx_internal static var _FunkeysGamePlayer_StylesInit_done:Boolean = false;
      
      private var _1584105757viewStack:ViewStack;
      
      private var _1282133823fadeIn:Fade;
      
      private var pulseInc:Number = 0.05;
      
      private var _embed_css_portal_down_png_183768508:Class = FunkeysGamePlayer__embed_css_portal_down_png_183768508;
      
      private var _459583688loadingScreen:Canvas;
      
      public var sfxLoseMusic:SoundResource;
      
      mx_internal var _bindings:Array = [];
      
      private var _1872072832playerApp:Canvas;
      
      private var _embed_css_portal_over_png_931756306:Class = FunkeysGamePlayer__embed_css_portal_over_png_931756306;
      
      private var facade:PlayerFacade = PlayerFacade.getInstance();
      
      private var _embed__font_Kid_Kosmic_bold_normal_1307311975:Class = FunkeysGamePlayer__embed__font_Kid_Kosmic_bold_normal_1307311975;
      
      private var _300130069gameWindowHud:GameWindowHud;
      
      public var musicVolume:Number = 1;
      
      private var _1091436750fadeOut:Fade;
      
      public var _FunkeysGamePlayer_VBox1:VBox;
      
      mx_internal var _watchers:Array = [];
      
      private var _156408510portalButton:Button;
      
      private var _embed_css_portal_up_png_430714747:Class = FunkeysGamePlayer__embed_css_portal_up_png_430714747;
      
      private var _731960962gameWindow:GameWindow;
      
      mx_internal var _bindingsBeginWithWord:Object = {};
      
      public var sfxWinMusic:SoundResource;
      
      mx_internal var _bindingsByDestination:Object = {};
      
      private var pulsePlayback:Number = 0;
      
      public var captureAllKeystrokes:Boolean = true;
      
      private var _embed_mxml__assets_mockingbird_logo_png_35373904:Class = FunkeysGamePlayer__embed_mxml__assets_mockingbird_logo_png_35373904;
      
      private var _embed__font_Kid_Kosmic_medium_normal_570670743:Class = FunkeysGamePlayer__embed__font_Kid_Kosmic_medium_normal_570670743;
      
      private var sfxChannels:Dictionary = new Dictionary();
      
      private var _documentDescriptor_:UIComponentDescriptor = new UIComponentDescriptor({
         "type":Application,
         "propertiesFactory":function():Object
         {
            return {
               "width":800,
               "height":600,
               "childDescriptors":[new UIComponentDescriptor({
                  "type":ViewStack,
                  "id":"viewStack",
                  "propertiesFactory":function():Object
                  {
                     return {
                        "creationPolicy":"all",
                        "childDescriptors":[new UIComponentDescriptor({
                           "type":Canvas,
                           "id":"loadingScreen",
                           "propertiesFactory":function():Object
                           {
                              return {
                                 "styleName":"loadingScreen",
                                 "width":800,
                                 "height":600,
                                 "horizontalScrollPolicy":"off",
                                 "verticalScrollPolicy":"off",
                                 "childDescriptors":[new UIComponentDescriptor({
                                    "type":VBox,
                                    "id":"_FunkeysGamePlayer_VBox1",
                                    "stylesFactory":function():void
                                    {
                                       this.horizontalCenter = "0";
                                       this.verticalCenter = "0";
                                       this.horizontalAlign = "center";
                                       this.verticalAlign = "middle";
                                    },
                                    "propertiesFactory":function():Object
                                    {
                                       return {"childDescriptors":[new UIComponentDescriptor({
                                          "type":Image,
                                          "propertiesFactory":function():Object
                                          {
                                             return {"source":_embed_mxml__assets_mockingbird_logo_png_35373904};
                                          }
                                       }),new UIComponentDescriptor({
                                          "type":ProgressBar,
                                          "propertiesFactory":function():Object
                                          {
                                             return {
                                                "width":804,
                                                "indeterminate":true,
                                                "label":"",
                                                "labelPlacement":"bottom"
                                             };
                                          }
                                       })]};
                                    }
                                 })]
                              };
                           }
                        }),new UIComponentDescriptor({
                           "type":Canvas,
                           "id":"playerApp",
                           "propertiesFactory":function():Object
                           {
                              return {
                                 "styleName":"playerApp",
                                 "width":800,
                                 "height":600,
                                 "childDescriptors":[new UIComponentDescriptor({
                                    "type":GameWindow,
                                    "id":"gameWindow",
                                    "events":{"creationComplete":"__gameWindow_creationComplete"},
                                    "propertiesFactory":function():Object
                                    {
                                       return {
                                          "styleName":"playerAppGameWindow",
                                          "panningEnabled":false,
                                          "dragInstancesEnabled":false
                                       };
                                    }
                                 }),new UIComponentDescriptor({
                                    "type":GameWindowHud,
                                    "id":"gameWindowHud",
                                    "propertiesFactory":function():Object
                                    {
                                       return {"styleName":"playerAppGameWindowHud"};
                                    }
                                 })]
                              };
                           }
                        })]
                     };
                  }
               }),new UIComponentDescriptor({
                  "type":Button,
                  "id":"portalButton",
                  "events":{"click":"__portalButton_click"},
                  "propertiesFactory":function():Object
                  {
                     return {"styleName":"portalButton"};
                  }
               })]
            };
         }
      });
      
      public var sfxVolume:Number = 1;
      
      public function FunkeysGamePlayer()
      {
         super();
         mx_internal::_document = this;
         mx_internal::_FunkeysGamePlayer_StylesInit();
         this.layout = "absolute";
         this.width = 800;
         this.height = 600;
         _FunkeysGamePlayer_Fade2_i();
         _FunkeysGamePlayer_Fade1_i();
         this.addEventListener("creationComplete",___FunkeysGamePlayer_Application1_creationComplete);
         this.addEventListener("addedToStage",___FunkeysGamePlayer_Application1_addedToStage);
         this.addEventListener("enterFrame",___FunkeysGamePlayer_Application1_enterFrame);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil) : void
      {
         FunkeysGamePlayer._watcherSetupUtil = param1;
      }
      
      public function __gameWindow_creationComplete(param1:FlexEvent) : void
      {
         initGameWindow();
      }
      
      public function ___FunkeysGamePlayer_Application1_creationComplete(param1:FlexEvent) : void
      {
         facade.startup(this);
      }
      
      override public function initialize() : void
      {
         var bindings:Array;
         var watchers:Array;
         var i:uint;
         var target:FunkeysGamePlayer = null;
         var watcherSetupUtilClass:Object = null;
         mx_internal::setDocumentDescriptor(_documentDescriptor_);
         bindings = _FunkeysGamePlayer_bindingsSetup();
         watchers = [];
         target = this;
         if(_watcherSetupUtil == null)
         {
            watcherSetupUtilClass = getDefinitionByName("_FunkeysGamePlayerWatcherSetupUtil");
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
      
      public function set fadeIn(param1:Fade) : void
      {
         var _loc2_:Object = this._1282133823fadeIn;
         if(_loc2_ !== param1)
         {
            this._1282133823fadeIn = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"fadeIn",_loc2_,param1));
         }
      }
      
      private function onGameWindowEnterFrame(param1:Event) : void
      {
         pulsePlayback += pulseInc;
         if(pulsePlayback > 1 || pulsePlayback < 0)
         {
            pulsePlayback -= pulseInc;
            pulseInc *= -1;
         }
         var _loc2_:Number = (PULSE_MAX_SIZE - PULSE_MIN_SIZE) * pulsePlayback + PULSE_MIN_SIZE;
         gameWindow.gameEngine.gameView.filters = [new GlowFilter(PULSE_COLOR,PULSE_ALPHA,_loc2_,_loc2_,2,1,true)];
      }
      
      public function set playerApp(param1:Canvas) : void
      {
         var _loc2_:Object = this._1872072832playerApp;
         if(_loc2_ !== param1)
         {
            this._1872072832playerApp = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"playerApp",_loc2_,param1));
         }
      }
      
      private function stealKeyboardFocus() : void
      {
         if(!captureAllKeystrokes)
         {
            return;
         }
         if(stage)
         {
            stage.focus = gameWindow;
         }
      }
      
      private function _FunkeysGamePlayer_Fade1_i() : Fade
      {
         var _loc1_:Fade = new Fade();
         fadeOut = _loc1_;
         _loc1_.alphaFrom = 1;
         _loc1_.alphaTo = 0;
         return _loc1_;
      }
      
      public function stopSfx(param1:SoundResource) : void
      {
         var _loc2_:SoundChannel = null;
         if(Boolean(param1) && Boolean(sfxChannels[param1]))
         {
            _loc2_ = sfxChannels[param1];
            _loc2_.stop();
            _loc2_ = null;
            delete sfxChannels[param1];
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get gameWindowHud() : GameWindowHud
      {
         return this._300130069gameWindowHud;
      }
      
      private function handleKeyboard(param1:KeyboardEvent) : void
      {
         if(!captureAllKeystrokes)
         {
            return;
         }
         if(gameWindow)
         {
            gameWindow.handleKeyboardEvent(param1);
            gameWindow.focusOnPlayer();
         }
         param1.stopImmediatePropagation();
      }
      
      public function playSfx(param1:SoundResource, param2:int = 0, param3:Number = 1) : void
      {
         stopSfx(param1);
         if(Boolean(param1) && Boolean(param1.sound))
         {
            sfxChannels[param1] = param1.sound.play(0,param2,new SoundTransform(param3));
         }
      }
      
      private function initGameWindow() : void
      {
         gameWindow.gameEngine.addEventListener("gameOver",onGameOver);
         gameWindow.gameEngine.addEventListener("youWin",onYouWin);
      }
      
      public function set portalButton(param1:Button) : void
      {
         var _loc2_:Object = this._156408510portalButton;
         if(_loc2_ !== param1)
         {
            this._156408510portalButton = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"portalButton",_loc2_,param1));
         }
      }
      
      public function __portalButton_click(param1:MouseEvent) : void
      {
         facade.sendNotification(PlayerFacade.QUIT_GAME);
      }
      
      [Bindable(event="propertyChange")]
      public function get fadeOut() : Fade
      {
         return this._1091436750fadeOut;
      }
      
      public function ___FunkeysGamePlayer_Application1_enterFrame(param1:Event) : void
      {
         stealKeyboardFocus();
      }
      
      public function set gameWindow(param1:GameWindow) : void
      {
         var _loc2_:Object = this._731960962gameWindow;
         if(_loc2_ !== param1)
         {
            this._731960962gameWindow = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"gameWindow",_loc2_,param1));
         }
      }
      
      private function _FunkeysGamePlayer_bindingExprs() : void
      {
         var _loc1_:* = undefined;
         _loc1_ = fadeIn;
         _loc1_ = fadeOut;
         _loc1_ = [new DropShadowFilter(2,45,0,0.5,8,8,1,BitmapFilterQuality.HIGH)];
         _loc1_ = fadeIn;
         _loc1_ = fadeOut;
         _loc1_ = gameWindow;
      }
      
      [Bindable(event="propertyChange")]
      public function get fadeIn() : Fade
      {
         return this._1282133823fadeIn;
      }
      
      public function stopGameWindowPulseEffect() : void
      {
         gameWindow.gameEngine.gameView.filters = [];
         gameWindow.gameEngine.gameView.removeEventListener(Event.ENTER_FRAME,onGameWindowEnterFrame);
      }
      
      public function set loadingScreen(param1:Canvas) : void
      {
         var _loc2_:Object = this._459583688loadingScreen;
         if(_loc2_ !== param1)
         {
            this._459583688loadingScreen = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"loadingScreen",_loc2_,param1));
         }
      }
      
      mx_internal function _FunkeysGamePlayer_StylesInit() : void
      {
         var style:CSSStyleDeclaration = null;
         var effects:Array = null;
         if(mx_internal::_FunkeysGamePlayer_StylesInit_done)
         {
            return;
         }
         mx_internal::_FunkeysGamePlayer_StylesInit_done = true;
         style = StyleManager.getStyleDeclaration(".gameWindow");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".gameWindow",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.right = 12;
               this.cornerRadius = 10;
               this.top = 80;
               this.left = 228;
               this.bottom = 100;
            };
         }
         style = StyleManager.getStyleDeclaration(".playerAppGameWindow");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".playerAppGameWindow",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.right = 20;
               this.cornerRadius = 10;
               this.top = 10;
               this.left = 20;
               this.bottom = 20;
            };
         }
         style = StyleManager.getStyleDeclaration(".helpLine");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".helpLine",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.right = 100;
               this.borderColor = 0;
               this.paddingLeft = 20;
               this.top = 520;
               this.fontWeight = "bold";
               this.borderStyle = "solid";
               this.paddingTop = 5;
               this.textAlign = "center";
               this.color = 0;
               this.cornerRadius = 10;
               this.paddingRight = 20;
               this.left = 100;
               this.bottom = 20;
               this.borderThickness = 3;
               this.backgroundColor = 16777215;
            };
         }
         style = StyleManager.getStyleDeclaration(".topLevelNavTab");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".topLevelNavTab",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.color = 16777215;
               this.fontSize = 14;
            };
         }
         style = StyleManager.getStyleDeclaration(".portalButton");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".portalButton",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.right = 0;
               this.top = 0;
               this.upSkin = _embed_css_portal_up_png_430714747;
               this.overSkin = _embed_css_portal_over_png_931756306;
               this.downSkin = _embed_css_portal_down_png_183768508;
            };
         }
         style = StyleManager.getStyleDeclaration(".alertButton");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".alertButton",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.fontSize = 10;
            };
         }
         style = StyleManager.getStyleDeclaration(".topLevelNavSelectedTabText");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".topLevelNavSelectedTabText",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.color = 16776960;
            };
         }
         style = StyleManager.getStyleDeclaration(".playerAppGameWindowHud");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".playerAppGameWindowHud",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.right = 100;
               this.top = 10;
               this.left = 20;
               this.fontSize = 18;
            };
         }
         style = StyleManager.getStyleDeclaration(".gameWindowHud");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".gameWindowHud",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.right = 12;
               this.top = 80;
               this.left = 228;
               this.fontSize = 12;
            };
         }
         style = StyleManager.getStyleDeclaration(".topLevelNav");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".topLevelNav",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.right = 10;
               this.top = 42;
               this.tabHeight = 30;
               this.tabOffset = 30;
               this.backgroundAlpha = 0;
               this.tabWidth = 110;
               this.borderStyle = "none";
               this.selectedTabTextStyleName = "topLevelNavSelectedTabText";
               this.paddingTop = 0;
               this.left = 10;
               this.tabStyleName = "topLevelNavTab";
               this.bottom = 90;
               this.horizontalGap = 10;
            };
         }
         style = StyleManager.getStyleDeclaration(".accordionHeader");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".accordionHeader",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.textAlign = "center";
            };
         }
      }
      
      private function captureKeyboard() : void
      {
         systemManager.addEventListener(KeyboardEvent.KEY_DOWN,handleKeyboard,false);
         systemManager.addEventListener(KeyboardEvent.KEY_UP,handleKeyboard,false);
         systemManager.addEventListener(KeyboardEvent.KEY_DOWN,handleKeyboard,true);
         systemManager.addEventListener(KeyboardEvent.KEY_UP,handleKeyboard,true);
      }
      
      [Bindable(event="propertyChange")]
      public function get loadingScreen() : Canvas
      {
         return this._459583688loadingScreen;
      }
      
      public function set viewStack(param1:ViewStack) : void
      {
         var _loc2_:Object = this._1584105757viewStack;
         if(_loc2_ !== param1)
         {
            this._1584105757viewStack = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"viewStack",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get gameWindow() : GameWindow
      {
         return this._731960962gameWindow;
      }
      
      public function continueSfx(param1:SoundResource, param2:int = 0, param3:Number = 1) : void
      {
         if(Boolean(param1) && !sfxChannels[param1])
         {
            playSfx(param1,param2,param3);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get portalButton() : Button
      {
         return this._156408510portalButton;
      }
      
      public function set gameWindowHud(param1:GameWindowHud) : void
      {
         var _loc2_:Object = this._300130069gameWindowHud;
         if(_loc2_ !== param1)
         {
            this._300130069gameWindowHud = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"gameWindowHud",_loc2_,param1));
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
      
      private function onGameOver(param1:Event) : void
      {
         facade.sendNotification(PlayerFacade.GAME_OVER_LOSE);
      }
      
      public function startGameWindowPulseEffect() : void
      {
         gameWindow.gameEngine.gameView.addEventListener(Event.ENTER_FRAME,onGameWindowEnterFrame);
         gameWindow.gameEngine.gameView.filters = [new GlowFilter(PULSE_COLOR,PULSE_ALPHA,PULSE_MIN_SIZE,PULSE_MIN_SIZE,2,1,true)];
         pulsePlayback = 0;
         pulseInc = PULSE_SPEED;
      }
      
      private function _FunkeysGamePlayer_Fade2_i() : Fade
      {
         var _loc1_:Fade = new Fade();
         fadeIn = _loc1_;
         _loc1_.alphaFrom = 0;
         _loc1_.alphaTo = 1;
         return _loc1_;
      }
      
      public function ___FunkeysGamePlayer_Application1_addedToStage(param1:Event) : void
      {
         captureKeyboard();
      }
      
      [Bindable(event="propertyChange")]
      public function get viewStack() : ViewStack
      {
         return this._1584105757viewStack;
      }
      
      [Bindable(event="propertyChange")]
      public function get playerApp() : Canvas
      {
         return this._1872072832playerApp;
      }
      
      private function _FunkeysGamePlayer_bindingsSetup() : Array
      {
         var binding:Binding = null;
         var result:Array = [];
         binding = new Binding(this,function():*
         {
            return fadeIn;
         },function(param1:*):void
         {
            loadingScreen.setStyle("showEffect",param1);
         },"loadingScreen.showEffect");
         result[0] = binding;
         binding = new Binding(this,function():*
         {
            return fadeOut;
         },function(param1:*):void
         {
            loadingScreen.setStyle("hideEffect",param1);
         },"loadingScreen.hideEffect");
         result[1] = binding;
         binding = new Binding(this,function():Array
         {
            return [new DropShadowFilter(2,45,0,0.5,8,8,1,BitmapFilterQuality.HIGH)];
         },function(param1:Array):void
         {
            _FunkeysGamePlayer_VBox1.filters = param1;
         },"_FunkeysGamePlayer_VBox1.filters");
         result[2] = binding;
         binding = new Binding(this,function():*
         {
            return fadeIn;
         },function(param1:*):void
         {
            playerApp.setStyle("showEffect",param1);
         },"playerApp.showEffect");
         result[3] = binding;
         binding = new Binding(this,function():*
         {
            return fadeOut;
         },function(param1:*):void
         {
            playerApp.setStyle("hideEffect",param1);
         },"playerApp.hideEffect");
         result[4] = binding;
         binding = new Binding(this,function():GameWindow
         {
            return gameWindow;
         },function(param1:GameWindow):void
         {
            gameWindowHud.gameWindow = param1;
         },"gameWindowHud.gameWindow");
         result[5] = binding;
         return result;
      }
      
      private function onYouWin(param1:Event) : void
      {
         facade.sendNotification(PlayerFacade.GAME_OVER_WIN);
      }
   }
}

