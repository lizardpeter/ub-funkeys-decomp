package
{
   import com.mockingbirdgames.controls.GameWindow;
   import com.mockingbirdgames.document.BackgroundResource;
   import com.mockingbirdgames.document.ObjectResource;
   import com.mockingbirdgames.document.Resource;
   import com.mockingbirdgames.document.SoundResource;
   import com.mockingbirdgames.events.GameWindowEvent;
   import com.mockingbirdgames.funkeysapp.ApplicationFacade;
   import com.mockingbirdgames.funkeysapp.model.GamekitProxy;
   import com.mockingbirdgames.funkeysapp.model.vo.SceneSizeVO;
   import com.mockingbirdgames.funkeysapp.view.controls.GameWindowHud;
   import com.mockingbirdgames.funkeysapp.view.controls.ObjectTile;
   import com.mockingbirdgames.funkeysapp.view.controls.ObjectTileList;
   import com.mockingbirdgames.funkeysapp.view.controls.PatchedTabNavigator;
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
   import mx.containers.Accordion;
   import mx.containers.Box;
   import mx.containers.Canvas;
   import mx.containers.HBox;
   import mx.containers.Tile;
   import mx.containers.VBox;
   import mx.containers.ViewStack;
   import mx.controls.Alert;
   import mx.controls.Button;
   import mx.controls.Image;
   import mx.controls.Label;
   import mx.controls.ProgressBar;
   import mx.controls.RadioButton;
   import mx.controls.RadioButtonGroup;
   import mx.controls.Spacer;
   import mx.controls.TextArea;
   import mx.controls.TextInput;
   import mx.controls.TileList;
   import mx.core.Application;
   import mx.core.ClassFactory;
   import mx.core.Repeater;
   import mx.core.UIComponent;
   import mx.core.UIComponentDescriptor;
   import mx.core.mx_internal;
   import mx.effects.Fade;
   import mx.events.CloseEvent;
   import mx.events.DragEvent;
   import mx.events.FlexEvent;
   import mx.events.IndexChangedEvent;
   import mx.events.ListEvent;
   import mx.events.PropertyChangeEvent;
   import mx.managers.DragManager;
   import mx.managers.LayoutManager;
   import mx.styles.*;
   
   use namespace mx_internal;
   
   public class FunkeysGamekitApp extends Application implements IBindingClient
   {
      
      private static var _watcherSetupUtil:IWatcherSetupUtil;
      
      public static const FLIPPER:String = "flipper";
      
      public static const ERASER:String = "eraser";
      
      public static const GRABBER:String = "grabber";
      
      private static const PULSE_COLOR:uint = 16711680;
      
      private static const PULSE_ALPHA:Number = 0.5;
      
      private static const PULSE_MIN_SIZE:Number = 8;
      
      private static const PULSE_MAX_SIZE:Number = 32;
      
      private static const PULSE_SPEED:Number = 0.05;
      
      private var _1584105757viewStack:ViewStack;
      
      private var _1282133823fadeIn:Fade;
      
      private var _2094809890eraserButton:Button;
      
      private var _2003593416pauseButton:Button;
      
      private var lastMapSize:int = 0;
      
      private var _1364137695hazardsList:ObjectTileList;
      
      private var _1788105872collectGoalRadioButton:RadioButton;
      
      private var mapShapeSmallSquare:Class = FunkeysGamekitApp_mapShapeSmallSquare;
      
      private var _1091436750fadeOut:Fade;
      
      private var _embed_mxml__assets_icon_zoom_png_1656615694:Class = FunkeysGamekitApp__embed_mxml__assets_icon_zoom_png_1656615694;
      
      private var _156408510portalButton:Button;
      
      private var _2069204838sceneSizes:ArrayCollection = new ArrayCollection();
      
      private const CursorFlipClass:Class = FunkeysGamekitApp_CursorFlipClass;
      
      public var _FunkeysGamekitApp_GameWindowHud1:GameWindowHud;
      
      mx_internal var _bindingsByDestination:Object = {};
      
      private var _embed_mxml__assets_mockingbird_logo_png_35373904:Class = FunkeysGamekitApp__embed_mxml__assets_mockingbird_logo_png_35373904;
      
      public var sfxGameObjectAdded:SoundResource;
      
      public var sfxGameObjectFlipped:SoundResource;
      
      private var mapShapeShortVertical:Class = FunkeysGamekitApp_mapShapeShortVertical;
      
      private var _836595211mapPage:Canvas;
      
      private var _830993832mainApp:Canvas;
      
      private var mapShapeIcons:Object;
      
      private var _embed_mxml__assets_icon_erase_png_1870259150:Class = FunkeysGamekitApp__embed_mxml__assets_icon_erase_png_1870259150;
      
      private var _369410217freezeButton:Button;
      
      private const CursorEraseClass:Class = FunkeysGamekitApp_CursorEraseClass;
      
      private var _413787362flipperButton:Button;
      
      private var facade:ApplicationFacade = ApplicationFacade.getInstance();
      
      private var _1259913262objectsList:ObjectTileList;
      
      private var _1968402114funkeyList:ObjectTileList;
      
      private var _1259802173objectsPage:Canvas;
      
      private var _159947229arriveGoalRadioButton:RadioButton;
      
      private var _1401113059buildPage:Canvas;
      
      private var _1732381872bigPictureButton:Button;
      
      public var sfxBuildMusic:SoundResource;
      
      private var mapShapeLongHorizontal:Class = FunkeysGamekitApp_mapShapeLongHorizontal;
      
      private var _embed_mxml__assets_icon_save_png_1564835570:Class = FunkeysGamekitApp__embed_mxml__assets_icon_save_png_1564835570;
      
      private var _790009131helpLine:TextArea;
      
      private var pulsePlayback:Number = 0;
      
      private var _969558156topLevelNav:PatchedTabNavigator;
      
      private var _1728746562goalPage:Canvas;
      
      private var _3565976tool:String = "grabber";
      
      public var _FunkeysGamekitApp_Tile1:Tile;
      
      private var _embed_mxml__assets_icon_flip_png_1921512238:Class = FunkeysGamekitApp__embed_mxml__assets_icon_flip_png_1921512238;
      
      private var _embed_mxml__assets_icon_snap_png_1565719840:Class = FunkeysGamekitApp__embed_mxml__assets_icon_snap_png_1565719840;
      
      private var _376370133grabberButton:Button;
      
      private var _embed_mxml__assets_icon_pause_png_829419630:Class = FunkeysGamekitApp__embed_mxml__assets_icon_pause_png_829419630;
      
      private var _1639054121captureAllKeystrokes:Boolean = true;
      
      private var _459583688loadingScreen:Canvas;
      
      public var sfxLoseMusic:SoundResource;
      
      public var _FunkeysGamekitApp_VBox1:VBox;
      
      private var _1403072733mapSizeRadioButtons:Array;
      
      private var _1321989235obstaclesPage:Canvas;
      
      private var _103455303mapBackgroundsList:TileList;
      
      private var _1059402302mapSizesRepeater:Repeater;
      
      private var _1968291025funkeyPage:Canvas;
      
      private var _930549879mapSizesGroup:RadioButtonGroup;
      
      private var _731960962gameWindow:GameWindow;
      
      private var _2072735316savePage:Canvas;
      
      private var _1321878146obstaclesList:ObjectTileList;
      
      public var sfxWinMusic:SoundResource;
      
      public var sfxGameObjectRemoved:SoundResource;
      
      private var _1338270826collectDestroyGoalRadioButton:RadioButton;
      
      private var _425184911latestThumb:Bitmap;
      
      private var mapShapeShortHorizontal:Class = FunkeysGamekitApp_mapShapeShortHorizontal;
      
      private var mapShapeLargeSquare:Class = FunkeysGamekitApp_mapShapeLargeSquare;
      
      private var _embed_mxml__assets_icon_reset_png_1358299232:Class = FunkeysGamekitApp__embed_mxml__assets_icon_reset_png_1358299232;
      
      private var sfxChannels:Dictionary = new Dictionary();
      
      private var pulseInc:Number = 0.05;
      
      private var _1287607775restartButton:Button;
      
      private var mapShapeTallVertical:Class = FunkeysGamekitApp_mapShapeTallVertical;
      
      mx_internal var _watchers:Array = [];
      
      public var musicVolume:Number = 1;
      
      private var _1598580382collectablesPage:Canvas;
      
      private var _1953945077textSaveName:TextInput;
      
      private var _1146912191testPage:Canvas;
      
      private const CursorGrabClass:Class = FunkeysGamekitApp_CursorGrabClass;
      
      public var sfxButtonClick:SoundResource;
      
      private var _601652548grabThumbButton:Button;
      
      private var _584254223saveButton:Button;
      
      private var _1598469293collectablesList:ObjectTileList;
      
      private var _1258309279resetButton:Button;
      
      private var helpStack:Array = ["","Select the shape and style of your game map!"];
      
      mx_internal var _bindingsBeginWithWord:Object = {};
      
      private var _embed_mxml__assets_icon_hand_png_1652748010:Class = FunkeysGamekitApp__embed_mxml__assets_icon_hand_png_1652748010;
      
      private var _990649604gameThumb:Image;
      
      private var _selectedObject:ObjectResource;
      
      private var _1364248784hazardsPage:Canvas;
      
      private var _1947209056destroyGoalRadioButton:RadioButton;
      
      private var _2082492633sceneBackgrounds:ArrayCollection = new ArrayCollection();
      
      mx_internal var _bindings:Array = [];
      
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
                                    "id":"_FunkeysGamekitApp_VBox1",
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
                           "id":"mainApp",
                           "propertiesFactory":function():Object
                           {
                              return {
                                 "styleName":"mainApp",
                                 "width":800,
                                 "height":600,
                                 "childDescriptors":[new UIComponentDescriptor({
                                    "type":PatchedTabNavigator,
                                    "id":"topLevelNav",
                                    "events":{
                                       "creationComplete":"__topLevelNav_creationComplete",
                                       "change":"__topLevelNav_change"
                                    },
                                    "propertiesFactory":function():Object
                                    {
                                       return {
                                          "styleName":"topLevelNav",
                                          "creationPolicy":"all",
                                          "childDescriptors":[new UIComponentDescriptor({
                                             "type":Canvas,
                                             "id":"mapPage",
                                             "events":{
                                                "show":"__mapPage_show",
                                                "hide":"__mapPage_hide"
                                             },
                                             "propertiesFactory":function():Object
                                             {
                                                return {
                                                   "styleName":"mapPage",
                                                   "label":"MAP",
                                                   "childDescriptors":[new UIComponentDescriptor({
                                                      "type":Box,
                                                      "propertiesFactory":function():Object
                                                      {
                                                         return {
                                                            "percentWidth":100,
                                                            "percentHeight":100,
                                                            "styleName":"mapPageBackground",
                                                            "blendMode":"multiply"
                                                         };
                                                      }
                                                   }),new UIComponentDescriptor({
                                                      "type":VBox,
                                                      "stylesFactory":function():void
                                                      {
                                                         this.left = "10";
                                                         this.top = "8";
                                                         this.verticalGap = 10;
                                                      },
                                                      "propertiesFactory":function():Object
                                                      {
                                                         return {
                                                            "width":200,
                                                            "height":420,
                                                            "childDescriptors":[new UIComponentDescriptor({
                                                               "type":VBox,
                                                               "propertiesFactory":function():Object
                                                               {
                                                                  return {
                                                                     "width":200,
                                                                     "height":200,
                                                                     "childDescriptors":[new UIComponentDescriptor({
                                                                        "type":Label,
                                                                        "stylesFactory":function():void
                                                                        {
                                                                           this.fontSize = 16;
                                                                        },
                                                                        "propertiesFactory":function():Object
                                                                        {
                                                                           return {"text":"MAP SHAPE"};
                                                                        }
                                                                     }),new UIComponentDescriptor({
                                                                        "type":Tile,
                                                                        "id":"_FunkeysGamekitApp_Tile1",
                                                                        "stylesFactory":function():void
                                                                        {
                                                                           this.horizontalGap = 0;
                                                                           this.verticalGap = 0;
                                                                        },
                                                                        "propertiesFactory":function():Object
                                                                        {
                                                                           return {
                                                                              "width":200,
                                                                              "height":160,
                                                                              "tileWidth":100,
                                                                              "tileHeight":75,
                                                                              "childDescriptors":[new UIComponentDescriptor({
                                                                                 "type":Repeater,
                                                                                 "id":"mapSizesRepeater",
                                                                                 "propertiesFactory":function():Object
                                                                                 {
                                                                                    return {"childDescriptors":[new UIComponentDescriptor({
                                                                                       "type":RadioButton,
                                                                                       "id":"mapSizeRadioButtons",
                                                                                       "events":{"click":"__mapSizeRadioButtons_click"},
                                                                                       "propertiesFactory":function():Object
                                                                                       {
                                                                                          return {
                                                                                             "width":100,
                                                                                             "height":75,
                                                                                             "groupName":"mapSizesGroup"
                                                                                          };
                                                                                       }
                                                                                    })]};
                                                                                 }
                                                                              })]
                                                                           };
                                                                        }
                                                                     })]
                                                                  };
                                                               }
                                                            }),new UIComponentDescriptor({
                                                               "type":VBox,
                                                               "events":{
                                                                  "rollOver":"___FunkeysGamekitApp_VBox4_rollOver",
                                                                  "rollOut":"___FunkeysGamekitApp_VBox4_rollOut"
                                                               },
                                                               "propertiesFactory":function():Object
                                                               {
                                                                  return {
                                                                     "width":200,
                                                                     "height":200,
                                                                     "childDescriptors":[new UIComponentDescriptor({
                                                                        "type":Label,
                                                                        "stylesFactory":function():void
                                                                        {
                                                                           this.fontSize = 16;
                                                                        },
                                                                        "propertiesFactory":function():Object
                                                                        {
                                                                           return {"text":"BACKGROUND"};
                                                                        }
                                                                     }),new UIComponentDescriptor({
                                                                        "type":TileList,
                                                                        "id":"mapBackgroundsList",
                                                                        "events":{
                                                                           "change":"__mapBackgroundsList_change",
                                                                           "itemClick":"__mapBackgroundsList_itemClick"
                                                                        },
                                                                        "stylesFactory":function():void
                                                                        {
                                                                           this.borderStyle = "none";
                                                                           this.backgroundAlpha = 0;
                                                                        },
                                                                        "propertiesFactory":function():Object
                                                                        {
                                                                           return {
                                                                              "width":200,
                                                                              "height":160,
                                                                              "itemRenderer":_FunkeysGamekitApp_ClassFactory1_c()
                                                                           };
                                                                        }
                                                                     })]
                                                                  };
                                                               }
                                                            })]
                                                         };
                                                      }
                                                   })]
                                                };
                                             }
                                          }),new UIComponentDescriptor({
                                             "type":Canvas,
                                             "id":"goalPage",
                                             "events":{
                                                "show":"__goalPage_show",
                                                "hide":"__goalPage_hide"
                                             },
                                             "propertiesFactory":function():Object
                                             {
                                                return {
                                                   "styleName":"goalPage",
                                                   "label":"GOAL",
                                                   "childDescriptors":[new UIComponentDescriptor({
                                                      "type":Box,
                                                      "propertiesFactory":function():Object
                                                      {
                                                         return {
                                                            "percentWidth":100,
                                                            "percentHeight":100,
                                                            "styleName":"goalPageBackground",
                                                            "blendMode":"multiply"
                                                         };
                                                      }
                                                   }),new UIComponentDescriptor({
                                                      "type":VBox,
                                                      "stylesFactory":function():void
                                                      {
                                                         this.left = "10";
                                                         this.top = "8";
                                                         this.verticalGap = 5;
                                                      },
                                                      "propertiesFactory":function():Object
                                                      {
                                                         return {
                                                            "width":200,
                                                            "height":420,
                                                            "childDescriptors":[new UIComponentDescriptor({
                                                               "type":RadioButton,
                                                               "id":"arriveGoalRadioButton",
                                                               "events":{
                                                                  "click":"__arriveGoalRadioButton_click",
                                                                  "rollOver":"__arriveGoalRadioButton_rollOver",
                                                                  "rollOut":"__arriveGoalRadioButton_rollOut"
                                                               },
                                                               "propertiesFactory":function():Object
                                                               {
                                                                  return {
                                                                     "styleName":"arriveAtGoal",
                                                                     "width":200,
                                                                     "height":100,
                                                                     "groupName":"goalsGroup"
                                                                  };
                                                               }
                                                            }),new UIComponentDescriptor({
                                                               "type":RadioButton,
                                                               "id":"collectGoalRadioButton",
                                                               "events":{
                                                                  "click":"__collectGoalRadioButton_click",
                                                                  "rollOver":"__collectGoalRadioButton_rollOver",
                                                                  "rollOut":"__collectGoalRadioButton_rollOut"
                                                               },
                                                               "propertiesFactory":function():Object
                                                               {
                                                                  return {
                                                                     "styleName":"collectAllGoal",
                                                                     "width":200,
                                                                     "height":100,
                                                                     "groupName":"goalsGroup"
                                                                  };
                                                               }
                                                            }),new UIComponentDescriptor({
                                                               "type":RadioButton,
                                                               "id":"destroyGoalRadioButton",
                                                               "events":{
                                                                  "click":"__destroyGoalRadioButton_click",
                                                                  "rollOver":"__destroyGoalRadioButton_rollOver",
                                                                  "rollOut":"__destroyGoalRadioButton_rollOut"
                                                               },
                                                               "propertiesFactory":function():Object
                                                               {
                                                                  return {
                                                                     "styleName":"destroyAllGoal",
                                                                     "width":200,
                                                                     "height":100,
                                                                     "groupName":"goalsGroup"
                                                                  };
                                                               }
                                                            }),new UIComponentDescriptor({
                                                               "type":RadioButton,
                                                               "id":"collectDestroyGoalRadioButton",
                                                               "events":{
                                                                  "click":"__collectDestroyGoalRadioButton_click",
                                                                  "rollOver":"__collectDestroyGoalRadioButton_rollOver",
                                                                  "rollOut":"__collectDestroyGoalRadioButton_rollOut"
                                                               },
                                                               "propertiesFactory":function():Object
                                                               {
                                                                  return {
                                                                     "styleName":"collectDestroyAllGoal",
                                                                     "width":200,
                                                                     "height":100,
                                                                     "groupName":"goalsGroup"
                                                                  };
                                                               }
                                                            })]
                                                         };
                                                      }
                                                   })]
                                                };
                                             }
                                          }),new UIComponentDescriptor({
                                             "type":Canvas,
                                             "id":"buildPage",
                                             "events":{
                                                "show":"__buildPage_show",
                                                "hide":"__buildPage_hide"
                                             },
                                             "propertiesFactory":function():Object
                                             {
                                                return {
                                                   "styleName":"buildPage",
                                                   "label":"BUILD",
                                                   "childDescriptors":[new UIComponentDescriptor({
                                                      "type":Box,
                                                      "propertiesFactory":function():Object
                                                      {
                                                         return {
                                                            "percentWidth":100,
                                                            "percentHeight":100,
                                                            "styleName":"buildPageBackground",
                                                            "blendMode":"multiply"
                                                         };
                                                      }
                                                   }),new UIComponentDescriptor({
                                                      "type":VBox,
                                                      "stylesFactory":function():void
                                                      {
                                                         this.left = "10";
                                                         this.top = "8";
                                                         this.verticalGap = 5;
                                                      },
                                                      "propertiesFactory":function():Object
                                                      {
                                                         return {
                                                            "width":200,
                                                            "height":430,
                                                            "childDescriptors":[new UIComponentDescriptor({
                                                               "type":HBox,
                                                               "stylesFactory":function():void
                                                               {
                                                                  this.horizontalGap = 10;
                                                               },
                                                               "propertiesFactory":function():Object
                                                               {
                                                                  return {"childDescriptors":[new UIComponentDescriptor({
                                                                     "type":Button,
                                                                     "id":"grabberButton",
                                                                     "events":{
                                                                        "click":"__grabberButton_click",
                                                                        "rollOver":"__grabberButton_rollOver",
                                                                        "rollOut":"__grabberButton_rollOut"
                                                                     },
                                                                     "stylesFactory":function():void
                                                                     {
                                                                        this.icon = _embed_mxml__assets_icon_hand_png_1652748010;
                                                                     },
                                                                     "propertiesFactory":function():Object
                                                                     {
                                                                        return {
                                                                           "width":60,
                                                                           "height":60
                                                                        };
                                                                     }
                                                                  }),new UIComponentDescriptor({
                                                                     "type":Button,
                                                                     "id":"eraserButton",
                                                                     "events":{
                                                                        "click":"__eraserButton_click",
                                                                        "rollOver":"__eraserButton_rollOver",
                                                                        "rollOut":"__eraserButton_rollOut"
                                                                     },
                                                                     "stylesFactory":function():void
                                                                     {
                                                                        this.icon = _embed_mxml__assets_icon_erase_png_1870259150;
                                                                     },
                                                                     "propertiesFactory":function():Object
                                                                     {
                                                                        return {
                                                                           "width":60,
                                                                           "height":60
                                                                        };
                                                                     }
                                                                  }),new UIComponentDescriptor({
                                                                     "type":Button,
                                                                     "id":"flipperButton",
                                                                     "events":{
                                                                        "click":"__flipperButton_click",
                                                                        "rollOver":"__flipperButton_rollOver",
                                                                        "rollOut":"__flipperButton_rollOut"
                                                                     },
                                                                     "stylesFactory":function():void
                                                                     {
                                                                        this.icon = _embed_mxml__assets_icon_flip_png_1921512238;
                                                                     },
                                                                     "propertiesFactory":function():Object
                                                                     {
                                                                        return {
                                                                           "width":60,
                                                                           "height":60
                                                                        };
                                                                     }
                                                                  })]};
                                                               }
                                                            }),new UIComponentDescriptor({
                                                               "type":Accordion,
                                                               "events":{
                                                                  "rollOver":"___FunkeysGamekitApp_Accordion1_rollOver",
                                                                  "rollOut":"___FunkeysGamekitApp_Accordion1_rollOut",
                                                                  "change":"___FunkeysGamekitApp_Accordion1_change"
                                                               },
                                                               "propertiesFactory":function():Object
                                                               {
                                                                  return {
                                                                     "width":200,
                                                                     "height":290,
                                                                     "creationPolicy":"all",
                                                                     "childDescriptors":[new UIComponentDescriptor({
                                                                        "type":Canvas,
                                                                        "id":"obstaclesPage",
                                                                        "propertiesFactory":function():Object
                                                                        {
                                                                           return {
                                                                              "label":"OBSTACLES",
                                                                              "percentWidth":100,
                                                                              "percentHeight":100,
                                                                              "childDescriptors":[new UIComponentDescriptor({
                                                                                 "type":ObjectTileList,
                                                                                 "id":"obstaclesList",
                                                                                 "events":{
                                                                                    "mouseOver":"__obstaclesList_mouseOver",
                                                                                    "mouseOut":"__obstaclesList_mouseOut"
                                                                                 },
                                                                                 "stylesFactory":function():void
                                                                                 {
                                                                                    this.top = "0";
                                                                                    this.left = "0";
                                                                                    this.right = "0";
                                                                                    this.bottom = "0";
                                                                                 },
                                                                                 "propertiesFactory":function():Object
                                                                                 {
                                                                                    return {"dragEnabled":true};
                                                                                 }
                                                                              })]
                                                                           };
                                                                        }
                                                                     }),new UIComponentDescriptor({
                                                                        "type":Canvas,
                                                                        "id":"objectsPage",
                                                                        "propertiesFactory":function():Object
                                                                        {
                                                                           return {
                                                                              "label":"OBJECTS",
                                                                              "percentWidth":100,
                                                                              "percentHeight":100,
                                                                              "childDescriptors":[new UIComponentDescriptor({
                                                                                 "type":ObjectTileList,
                                                                                 "id":"objectsList",
                                                                                 "events":{
                                                                                    "mouseOver":"__objectsList_mouseOver",
                                                                                    "mouseOut":"__objectsList_mouseOut"
                                                                                 },
                                                                                 "stylesFactory":function():void
                                                                                 {
                                                                                    this.top = "0";
                                                                                    this.left = "0";
                                                                                    this.right = "0";
                                                                                    this.bottom = "0";
                                                                                 },
                                                                                 "propertiesFactory":function():Object
                                                                                 {
                                                                                    return {"dragEnabled":true};
                                                                                 }
                                                                              })]
                                                                           };
                                                                        }
                                                                     }),new UIComponentDescriptor({
                                                                        "type":Canvas,
                                                                        "id":"collectablesPage",
                                                                        "propertiesFactory":function():Object
                                                                        {
                                                                           return {
                                                                              "label":"COLLECTABLES",
                                                                              "percentWidth":100,
                                                                              "percentHeight":100,
                                                                              "childDescriptors":[new UIComponentDescriptor({
                                                                                 "type":ObjectTileList,
                                                                                 "id":"collectablesList",
                                                                                 "events":{
                                                                                    "mouseOver":"__collectablesList_mouseOver",
                                                                                    "mouseOut":"__collectablesList_mouseOut"
                                                                                 },
                                                                                 "stylesFactory":function():void
                                                                                 {
                                                                                    this.top = "0";
                                                                                    this.left = "0";
                                                                                    this.right = "0";
                                                                                    this.bottom = "0";
                                                                                 },
                                                                                 "propertiesFactory":function():Object
                                                                                 {
                                                                                    return {"dragEnabled":true};
                                                                                 }
                                                                              })]
                                                                           };
                                                                        }
                                                                     }),new UIComponentDescriptor({
                                                                        "type":Canvas,
                                                                        "id":"hazardsPage",
                                                                        "propertiesFactory":function():Object
                                                                        {
                                                                           return {
                                                                              "label":"HAZARDS",
                                                                              "percentWidth":100,
                                                                              "percentHeight":100,
                                                                              "childDescriptors":[new UIComponentDescriptor({
                                                                                 "type":ObjectTileList,
                                                                                 "id":"hazardsList",
                                                                                 "events":{
                                                                                    "mouseOver":"__hazardsList_mouseOver",
                                                                                    "mouseOut":"__hazardsList_mouseOut"
                                                                                 },
                                                                                 "stylesFactory":function():void
                                                                                 {
                                                                                    this.top = "0";
                                                                                    this.left = "0";
                                                                                    this.right = "0";
                                                                                    this.bottom = "0";
                                                                                 },
                                                                                 "propertiesFactory":function():Object
                                                                                 {
                                                                                    return {"dragEnabled":true};
                                                                                 }
                                                                              })]
                                                                           };
                                                                        }
                                                                     }),new UIComponentDescriptor({
                                                                        "type":Canvas,
                                                                        "id":"funkeyPage",
                                                                        "propertiesFactory":function():Object
                                                                        {
                                                                           return {
                                                                              "label":"FUNKEY SPECIFIC",
                                                                              "percentWidth":100,
                                                                              "percentHeight":100,
                                                                              "childDescriptors":[new UIComponentDescriptor({
                                                                                 "type":ObjectTileList,
                                                                                 "id":"funkeyList",
                                                                                 "events":{
                                                                                    "mouseOver":"__funkeyList_mouseOver",
                                                                                    "mouseOut":"__funkeyList_mouseOut"
                                                                                 },
                                                                                 "stylesFactory":function():void
                                                                                 {
                                                                                    this.top = "0";
                                                                                    this.left = "0";
                                                                                    this.right = "0";
                                                                                    this.bottom = "0";
                                                                                 },
                                                                                 "propertiesFactory":function():Object
                                                                                 {
                                                                                    return {"dragEnabled":true};
                                                                                 }
                                                                              })]
                                                                           };
                                                                        }
                                                                     })]
                                                                  };
                                                               }
                                                            }),new UIComponentDescriptor({
                                                               "type":HBox,
                                                               "stylesFactory":function():void
                                                               {
                                                                  this.horizontalGap = 10;
                                                               },
                                                               "propertiesFactory":function():Object
                                                               {
                                                                  return {"childDescriptors":[new UIComponentDescriptor({
                                                                     "type":Button,
                                                                     "id":"freezeButton",
                                                                     "events":{
                                                                        "click":"__freezeButton_click",
                                                                        "rollOver":"__freezeButton_rollOver",
                                                                        "rollOut":"__freezeButton_rollOut"
                                                                     },
                                                                     "stylesFactory":function():void
                                                                     {
                                                                        this.icon = _embed_mxml__assets_icon_pause_png_829419630;
                                                                     },
                                                                     "propertiesFactory":function():Object
                                                                     {
                                                                        return {
                                                                           "width":60,
                                                                           "height":60
                                                                        };
                                                                     }
                                                                  }),new UIComponentDescriptor({
                                                                     "type":Button,
                                                                     "id":"resetButton",
                                                                     "events":{
                                                                        "click":"__resetButton_click",
                                                                        "rollOver":"__resetButton_rollOver",
                                                                        "rollOut":"__resetButton_rollOut"
                                                                     },
                                                                     "stylesFactory":function():void
                                                                     {
                                                                        this.icon = _embed_mxml__assets_icon_reset_png_1358299232;
                                                                     },
                                                                     "propertiesFactory":function():Object
                                                                     {
                                                                        return {
                                                                           "width":60,
                                                                           "height":60
                                                                        };
                                                                     }
                                                                  }),new UIComponentDescriptor({
                                                                     "type":Button,
                                                                     "id":"bigPictureButton",
                                                                     "events":{
                                                                        "click":"__bigPictureButton_click",
                                                                        "rollOver":"__bigPictureButton_rollOver",
                                                                        "rollOut":"__bigPictureButton_rollOut"
                                                                     },
                                                                     "stylesFactory":function():void
                                                                     {
                                                                        this.icon = _embed_mxml__assets_icon_zoom_png_1656615694;
                                                                     },
                                                                     "propertiesFactory":function():Object
                                                                     {
                                                                        return {
                                                                           "width":60,
                                                                           "height":60,
                                                                           "toggle":true
                                                                        };
                                                                     }
                                                                  })]};
                                                               }
                                                            })]
                                                         };
                                                      }
                                                   })]
                                                };
                                             }
                                          }),new UIComponentDescriptor({
                                             "type":Canvas,
                                             "id":"testPage",
                                             "events":{
                                                "show":"__testPage_show",
                                                "hide":"__testPage_hide"
                                             },
                                             "propertiesFactory":function():Object
                                             {
                                                return {
                                                   "styleName":"testPage",
                                                   "label":"TEST",
                                                   "childDescriptors":[new UIComponentDescriptor({
                                                      "type":Box,
                                                      "propertiesFactory":function():Object
                                                      {
                                                         return {
                                                            "percentWidth":100,
                                                            "percentHeight":100,
                                                            "styleName":"testPageBackground",
                                                            "blendMode":"multiply"
                                                         };
                                                      }
                                                   }),new UIComponentDescriptor({
                                                      "type":HBox,
                                                      "stylesFactory":function():void
                                                      {
                                                         this.horizontalGap = 10;
                                                         this.left = "35";
                                                         this.top = "8";
                                                      },
                                                      "propertiesFactory":function():Object
                                                      {
                                                         return {
                                                            "width":200,
                                                            "childDescriptors":[new UIComponentDescriptor({
                                                               "type":Button,
                                                               "id":"pauseButton",
                                                               "events":{
                                                                  "click":"__pauseButton_click",
                                                                  "rollOver":"__pauseButton_rollOver",
                                                                  "rollOut":"__pauseButton_rollOut"
                                                               },
                                                               "stylesFactory":function():void
                                                               {
                                                                  this.icon = _embed_mxml__assets_icon_pause_png_829419630;
                                                               },
                                                               "propertiesFactory":function():Object
                                                               {
                                                                  return {
                                                                     "width":60,
                                                                     "height":60
                                                                  };
                                                               }
                                                            }),new UIComponentDescriptor({
                                                               "type":Button,
                                                               "id":"restartButton",
                                                               "events":{
                                                                  "click":"__restartButton_click",
                                                                  "rollOver":"__restartButton_rollOver",
                                                                  "rollOut":"__restartButton_rollOut"
                                                               },
                                                               "stylesFactory":function():void
                                                               {
                                                                  this.icon = _embed_mxml__assets_icon_reset_png_1358299232;
                                                               },
                                                               "propertiesFactory":function():Object
                                                               {
                                                                  return {
                                                                     "width":60,
                                                                     "height":60
                                                                  };
                                                               }
                                                            })]
                                                         };
                                                      }
                                                   }),new UIComponentDescriptor({
                                                      "type":HBox,
                                                      "stylesFactory":function():void
                                                      {
                                                         this.horizontalGap = 10;
                                                         this.left = "10";
                                                         this.bottom = "10";
                                                         this.verticalAlign = "bottom";
                                                      },
                                                      "propertiesFactory":function():Object
                                                      {
                                                         return {
                                                            "width":200,
                                                            "childDescriptors":[new UIComponentDescriptor({
                                                               "type":Button,
                                                               "id":"grabThumbButton",
                                                               "events":{
                                                                  "click":"__grabThumbButton_click",
                                                                  "rollOver":"__grabThumbButton_rollOver",
                                                                  "rollOut":"__grabThumbButton_rollOut"
                                                               },
                                                               "stylesFactory":function():void
                                                               {
                                                                  this.icon = _embed_mxml__assets_icon_snap_png_1565719840;
                                                               },
                                                               "propertiesFactory":function():Object
                                                               {
                                                                  return {
                                                                     "width":60,
                                                                     "height":60
                                                                  };
                                                               }
                                                            }),new UIComponentDescriptor({
                                                               "type":Image,
                                                               "id":"gameThumb",
                                                               "propertiesFactory":function():Object
                                                               {
                                                                  return {
                                                                     "width":130,
                                                                     "height":97
                                                                  };
                                                               }
                                                            })]
                                                         };
                                                      }
                                                   })]
                                                };
                                             }
                                          }),new UIComponentDescriptor({
                                             "type":Canvas,
                                             "id":"savePage",
                                             "events":{
                                                "show":"__savePage_show",
                                                "hide":"__savePage_hide"
                                             },
                                             "propertiesFactory":function():Object
                                             {
                                                return {
                                                   "styleName":"savePage",
                                                   "label":"SAVE",
                                                   "childDescriptors":[new UIComponentDescriptor({
                                                      "type":Box,
                                                      "propertiesFactory":function():Object
                                                      {
                                                         return {
                                                            "percentWidth":100,
                                                            "percentHeight":100,
                                                            "styleName":"savePageBackground",
                                                            "blendMode":"multiply"
                                                         };
                                                      }
                                                   }),new UIComponentDescriptor({
                                                      "type":VBox,
                                                      "stylesFactory":function():void
                                                      {
                                                         this.left = "10";
                                                         this.bottom = "10";
                                                         this.verticalGap = -2;
                                                      },
                                                      "propertiesFactory":function():Object
                                                      {
                                                         return {"childDescriptors":[new UIComponentDescriptor({
                                                            "type":Label,
                                                            "stylesFactory":function():void
                                                            {
                                                               this.fontSize = 16;
                                                            },
                                                            "propertiesFactory":function():Object
                                                            {
                                                               return {"text":"GAME NAME"};
                                                            }
                                                         }),new UIComponentDescriptor({
                                                            "type":TextInput,
                                                            "id":"textSaveName",
                                                            "events":{
                                                               "focusIn":"__textSaveName_focusIn",
                                                               "focusOut":"__textSaveName_focusOut"
                                                            },
                                                            "stylesFactory":function():void
                                                            {
                                                               this.fontSize = 12;
                                                            },
                                                            "propertiesFactory":function():Object
                                                            {
                                                               return {
                                                                  "width":200,
                                                                  "restrict":"a-zA-Z0-9",
                                                                  "maxChars":20
                                                               };
                                                            }
                                                         }),new UIComponentDescriptor({
                                                            "type":Spacer,
                                                            "propertiesFactory":function():Object
                                                            {
                                                               return {"height":12};
                                                            }
                                                         }),new UIComponentDescriptor({
                                                            "type":Button,
                                                            "id":"saveButton",
                                                            "events":{"click":"__saveButton_click"},
                                                            "stylesFactory":function():void
                                                            {
                                                               this.icon = _embed_mxml__assets_icon_save_png_1564835570;
                                                            },
                                                            "propertiesFactory":function():Object
                                                            {
                                                               return {
                                                                  "width":200,
                                                                  "height":60
                                                               };
                                                            }
                                                         })]};
                                                      }
                                                   })]
                                                };
                                             }
                                          })]
                                       };
                                    }
                                 }),new UIComponentDescriptor({
                                    "type":GameWindow,
                                    "id":"gameWindow",
                                    "events":{
                                       "objectInstanceClicked":"__gameWindow_objectInstanceClicked",
                                       "rollOver":"__gameWindow_rollOver",
                                       "rollOut":"__gameWindow_rollOut",
                                       "dragDrop":"__gameWindow_dragDrop",
                                       "dragEnter":"__gameWindow_dragEnter",
                                       "creationComplete":"__gameWindow_creationComplete"
                                    },
                                    "propertiesFactory":function():Object
                                    {
                                       return {"styleName":"gameWindow"};
                                    }
                                 }),new UIComponentDescriptor({
                                    "type":GameWindowHud,
                                    "id":"_FunkeysGamekitApp_GameWindowHud1",
                                    "propertiesFactory":function():Object
                                    {
                                       return {"styleName":"gameWindowHud"};
                                    }
                                 }),new UIComponentDescriptor({
                                    "type":TextArea,
                                    "id":"helpLine",
                                    "propertiesFactory":function():Object
                                    {
                                       return {
                                          "styleName":"helpLine",
                                          "mouseEnabled":false,
                                          "mouseChildren":false,
                                          "selectable":false,
                                          "text":"Select the shape and style of your game map!"
                                       };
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
      
      private var _2058277524sceneGoals:ArrayCollection = new ArrayCollection();
      
      public var sfxVolume:Number = 1;
      
      public function FunkeysGamekitApp()
      {
         mapShapeIcons = {
            "small-square":mapShapeSmallSquare,
            "large-square":mapShapeLargeSquare,
            "short-horizontal":mapShapeShortHorizontal,
            "long-horizontal":mapShapeLongHorizontal,
            "short-vertical":mapShapeShortVertical,
            "tall-vertical":mapShapeTallVertical
         };
         super();
         mx_internal::_document = this;
         this.layout = "absolute";
         this.width = 800;
         this.height = 600;
         _FunkeysGamekitApp_Fade2_i();
         _FunkeysGamekitApp_Fade1_i();
         _FunkeysGamekitApp_RadioButtonGroup1_i();
         this.addEventListener("creationComplete",___FunkeysGamekitApp_Application1_creationComplete);
         this.addEventListener("addedToStage",___FunkeysGamekitApp_Application1_addedToStage);
         this.addEventListener("enterFrame",___FunkeysGamekitApp_Application1_enterFrame);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil) : void
      {
         FunkeysGamekitApp._watcherSetupUtil = param1;
      }
      
      public function grabThumbnail() : BitmapData
      {
         var _loc1_:BitmapData = gameWindow.grabScreenshot();
         latestThumb = new Bitmap(_loc1_,"auto",true);
         return _loc1_;
      }
      
      public function __freezeButton_rollOver(param1:MouseEvent) : void
      {
         pushHelp("Freeze the game so you can edit it.");
      }
      
      public function set textSaveName(param1:TextInput) : void
      {
         var _loc2_:Object = this._1953945077textSaveName;
         if(_loc2_ !== param1)
         {
            this._1953945077textSaveName = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"textSaveName",_loc2_,param1));
         }
      }
      
      public function set gameThumb(param1:Image) : void
      {
         var _loc2_:Object = this._990649604gameThumb;
         if(_loc2_ !== param1)
         {
            this._990649604gameThumb = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"gameThumb",_loc2_,param1));
         }
      }
      
      public function __restartButton_click(param1:MouseEvent) : void
      {
         facade.sendNotification(ApplicationFacade.RESTART_SCENE);
         playSfx(sfxButtonClick,0,sfxVolume);
      }
      
      public function __buildPage_hide(param1:FlexEvent) : void
      {
         popHelp();
      }
      
      public function __savePage_hide(param1:FlexEvent) : void
      {
         popHelp();
      }
      
      [Bindable(event="propertyChange")]
      public function get textSaveName() : TextInput
      {
         return this._1953945077textSaveName;
      }
      
      public function __flipperButton_click(param1:MouseEvent) : void
      {
         facade.sendNotification(ApplicationFacade.FLIPPER_TOOL);
         playSfx(sfxButtonClick,0,sfxVolume);
      }
      
      private function set _1729356218selectedObject(param1:ObjectResource) : void
      {
         if(_selectedObject != param1)
         {
            _selectedObject = param1;
            obstaclesList.selectedItem = param1;
            objectsList.selectedItem = param1;
            collectablesList.selectedItem = param1;
            hazardsList.selectedItem = param1;
            funkeyList.selectedItem = param1;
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
      
      [Bindable(event="propertyChange")]
      public function get arriveGoalRadioButton() : RadioButton
      {
         return this._159947229arriveGoalRadioButton;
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
      
      [Bindable(event="propertyChange")]
      public function get restartButton() : Button
      {
         return this._1287607775restartButton;
      }
      
      public function __mapBackgroundsList_itemClick(param1:ListEvent) : void
      {
         playSfx(sfxButtonClick,0,sfxVolume);
      }
      
      public function __objectsList_mouseOut(param1:MouseEvent) : void
      {
         popHelp();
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
      
      public function set saveButton(param1:Button) : void
      {
         var _loc2_:Object = this._584254223saveButton;
         if(_loc2_ !== param1)
         {
            this._584254223saveButton = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"saveButton",_loc2_,param1));
         }
      }
      
      public function __saveButton_click(param1:MouseEvent) : void
      {
         facade.sendNotification(ApplicationFacade.SAVE_GAME,textSaveName.text);
         playSfx(sfxButtonClick,0,sfxVolume);
      }
      
      public function set buildPage(param1:Canvas) : void
      {
         var _loc2_:Object = this._1401113059buildPage;
         if(_loc2_ !== param1)
         {
            this._1401113059buildPage = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildPage",_loc2_,param1));
         }
      }
      
      public function __gameWindow_rollOver(param1:MouseEvent) : void
      {
         setMouseCursor();
      }
      
      [Bindable(event="propertyChange")]
      public function get buildPage() : Canvas
      {
         return this._1401113059buildPage;
      }
      
      [Bindable(event="propertyChange")]
      public function get testPage() : Canvas
      {
         return this._1146912191testPage;
      }
      
      public function ___FunkeysGamekitApp_VBox4_rollOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      [Bindable(event="propertyChange")]
      public function get mapPage() : Canvas
      {
         return this._836595211mapPage;
      }
      
      private function onChangeMapSizeConfirmClose(param1:CloseEvent) : void
      {
         if(param1.detail == Alert.YES)
         {
            facade.sendNotification(ApplicationFacade.CHANGE_SCENE_SIZE,mapSizesGroup.selectedValue);
            lastMapSize = int(mapSizesGroup.selectedValue);
         }
         else
         {
            RadioButton(mapSizeRadioButtons[lastMapSize]).selected = true;
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get mapBackgroundsList() : TileList
      {
         return this._103455303mapBackgroundsList;
      }
      
      public function __hazardsList_mouseOver(param1:MouseEvent) : void
      {
         if(param1.target is ObjectTile)
         {
            pushHelp(Resource(param1.target.data).label + ": " + Resource(param1.target.data).description);
         }
      }
      
      public function set arriveGoalRadioButton(param1:RadioButton) : void
      {
         var _loc2_:Object = this._159947229arriveGoalRadioButton;
         if(_loc2_ !== param1)
         {
            this._159947229arriveGoalRadioButton = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"arriveGoalRadioButton",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get sceneSizes() : ArrayCollection
      {
         return this._2069204838sceneSizes;
      }
      
      public function set mapPage(param1:Canvas) : void
      {
         var _loc2_:Object = this._836595211mapPage;
         if(_loc2_ !== param1)
         {
            this._836595211mapPage = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mapPage",_loc2_,param1));
         }
      }
      
      public function set mapSizeRadioButtons(param1:Array) : void
      {
         var _loc2_:Object = this._1403072733mapSizeRadioButtons;
         if(_loc2_ !== param1)
         {
            this._1403072733mapSizeRadioButtons = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mapSizeRadioButtons",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get mapSizesRepeater() : Repeater
      {
         return this._1059402302mapSizesRepeater;
      }
      
      public function __freezeButton_click(param1:MouseEvent) : void
      {
         facade.sendNotification(ApplicationFacade.FREEZE_SCENE);
         playSfx(sfxButtonClick,0,sfxVolume);
      }
      
      public function __testPage_show(param1:FlexEvent) : void
      {
         facade.sendNotification(ApplicationFacade.SHOW_TEST_PAGE);
         pushHelp("Test your creation!");
      }
      
      public function continueSfx(param1:SoundResource, param2:int = 0, param3:Number = 1) : void
      {
         if(Boolean(param1) && !sfxChannels[param1])
         {
            playSfx(param1,param2,param3);
         }
      }
      
      private function _FunkeysGamekitApp_bindingsSetup() : Array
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
            _FunkeysGamekitApp_VBox1.filters = param1;
         },"_FunkeysGamekitApp_VBox1.filters");
         result[2] = binding;
         binding = new Binding(this,function():*
         {
            return fadeIn;
         },function(param1:*):void
         {
            mainApp.setStyle("showEffect",param1);
         },"mainApp.showEffect");
         result[3] = binding;
         binding = new Binding(this,function():*
         {
            return fadeOut;
         },function(param1:*):void
         {
            mainApp.setStyle("hideEffect",param1);
         },"mainApp.hideEffect");
         result[4] = binding;
         binding = new Binding(this,function():Object
         {
            return sceneSizes;
         },function(param1:Object):void
         {
            mapSizesRepeater.dataProvider = param1;
         },"mapSizesRepeater.dataProvider");
         result[5] = binding;
         binding = new RepeatableBinding(this,function(param1:Array, param2:Array):Class
         {
            return mapShapeIcons[SceneSizeVO(mapSizesRepeater.mx_internal::getItemAt(param2[0])).id];
         },function(param1:Class, param2:Array):void
         {
            mapSizeRadioButtons[param2[0]].setStyle("icon",param1);
         },"mapSizeRadioButtons.icon");
         result[6] = binding;
         binding = new RepeatableBinding(this,function(param1:Array, param2:Array):Object
         {
            return param2[0];
         },function(param1:Object, param2:Array):void
         {
            mapSizeRadioButtons[param2[0]].value = param1;
         },"mapSizeRadioButtons.value");
         result[7] = binding;
         binding = new Binding(this,function():Number
         {
            return gameWindow.gameScaleX;
         },function(param1:Number):void
         {
            obstaclesList.dragScale = param1;
         },"obstaclesList.dragScale");
         result[8] = binding;
         binding = new Binding(this,function():Number
         {
            return gameWindow.gameScaleX;
         },function(param1:Number):void
         {
            objectsList.dragScale = param1;
         },"objectsList.dragScale");
         result[9] = binding;
         binding = new Binding(this,function():Number
         {
            return gameWindow.gameScaleX;
         },function(param1:Number):void
         {
            collectablesList.dragScale = param1;
         },"collectablesList.dragScale");
         result[10] = binding;
         binding = new Binding(this,function():Number
         {
            return gameWindow.gameScaleX;
         },function(param1:Number):void
         {
            hazardsList.dragScale = param1;
         },"hazardsList.dragScale");
         result[11] = binding;
         binding = new Binding(this,function():Number
         {
            return gameWindow.gameScaleX;
         },function(param1:Number):void
         {
            funkeyList.dragScale = param1;
         },"funkeyList.dragScale");
         result[12] = binding;
         binding = new Binding(this,function():Object
         {
            return latestThumb;
         },function(param1:Object):void
         {
            gameThumb.source = param1;
         },"gameThumb.source");
         result[13] = binding;
         binding = new Binding(this,function():Boolean
         {
            return textSaveName.text.length > 0;
         },function(param1:Boolean):void
         {
            saveButton.enabled = param1;
         },"saveButton.enabled");
         result[14] = binding;
         binding = new Binding(this,function():Boolean
         {
            return tool == GRABBER && !gameWindow.goalsEnabled;
         },function(param1:Boolean):void
         {
            gameWindow.panningEnabled = param1;
         },"gameWindow.panningEnabled");
         result[15] = binding;
         binding = new Binding(this,function():Boolean
         {
            return tool == GRABBER && !gameWindow.goalsEnabled;
         },function(param1:Boolean):void
         {
            gameWindow.dragInstancesEnabled = param1;
         },"gameWindow.dragInstancesEnabled");
         result[16] = binding;
         binding = new Binding(this,function():GameWindow
         {
            return gameWindow;
         },function(param1:GameWindow):void
         {
            _FunkeysGamekitApp_GameWindowHud1.gameWindow = param1;
         },"_FunkeysGamekitApp_GameWindowHud1.gameWindow");
         result[17] = binding;
         binding = new Binding(this,function():Boolean
         {
            return gameWindow.goalsEnabled;
         },function(param1:Boolean):void
         {
            _FunkeysGamekitApp_GameWindowHud1.visible = param1;
         },"_FunkeysGamekitApp_GameWindowHud1.visible");
         result[18] = binding;
         binding = new Binding(this,function():Number
         {
            return helpLine.text.length < 72 ? 16 : 12;
         },function(param1:Number):void
         {
            helpLine.setStyle("fontSize",param1);
         },"helpLine.fontSize");
         result[19] = binding;
         return result;
      }
      
      public function get selectedMapSize() : int
      {
         return int(mapSizesGroup.selectedValue);
      }
      
      public function __grabThumbButton_click(param1:MouseEvent) : void
      {
         facade.sendNotification(ApplicationFacade.GRAB_THUMBNAIL);
         playSfx(sfxButtonClick,0,sfxVolume);
      }
      
      public function __gameWindow_dragEnter(param1:DragEvent) : void
      {
         onGameWindowDragEnter(param1);
      }
      
      public function ___FunkeysGamekitApp_Application1_creationComplete(param1:FlexEvent) : void
      {
         init();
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
      
      public function __pauseButton_rollOver(param1:MouseEvent) : void
      {
         pushHelp("Pause your game.");
      }
      
      [Bindable(event="propertyChange")]
      public function get obstaclesPage() : Canvas
      {
         return this._1321989235obstaclesPage;
      }
      
      public function __gameWindow_objectInstanceClicked(param1:GameWindowEvent) : void
      {
         handleObjectInstanceClicked(param1);
      }
      
      public function __funkeyList_mouseOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      [Bindable(event="propertyChange")]
      public function get goalPage() : Canvas
      {
         return this._1728746562goalPage;
      }
      
      public function ___FunkeysGamekitApp_VBox4_rollOver(param1:MouseEvent) : void
      {
         pushHelp("Choose the background art for your game.");
      }
      
      public function __textSaveName_focusOut(param1:FocusEvent) : void
      {
         captureAllKeystrokes = true;
      }
      
      [Bindable(event="propertyChange")]
      public function get collectDestroyGoalRadioButton() : RadioButton
      {
         return this._1338270826collectDestroyGoalRadioButton;
      }
      
      public function __topLevelNav_creationComplete(param1:FlexEvent) : void
      {
         onTabNavCreationComplete();
      }
      
      public function set goalPage(param1:Canvas) : void
      {
         var _loc2_:Object = this._1728746562goalPage;
         if(_loc2_ !== param1)
         {
            this._1728746562goalPage = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"goalPage",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get gameWindow() : GameWindow
      {
         return this._731960962gameWindow;
      }
      
      public function set funkeyList(param1:ObjectTileList) : void
      {
         var _loc2_:Object = this._1968402114funkeyList;
         if(_loc2_ !== param1)
         {
            this._1968402114funkeyList = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"funkeyList",_loc2_,param1));
         }
      }
      
      public function __arriveGoalRadioButton_click(param1:MouseEvent) : void
      {
         facade.sendNotification(ApplicationFacade.CHANGE_SCENE_GOAL,0);
         playSfx(sfxButtonClick,0,sfxVolume);
      }
      
      public function set mapBackgroundsList(param1:TileList) : void
      {
         var _loc2_:Object = this._103455303mapBackgroundsList;
         if(_loc2_ !== param1)
         {
            this._103455303mapBackgroundsList = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mapBackgroundsList",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      private function get latestThumb() : Bitmap
      {
         return this._425184911latestThumb;
      }
      
      public function __mapPage_show(param1:FlexEvent) : void
      {
         facade.sendNotification(ApplicationFacade.SHOW_MAP_PAGE);
         pushHelp("Select the shape and style of your game map!");
      }
      
      public function set funkeyPage(param1:Canvas) : void
      {
         var _loc2_:Object = this._1968291025funkeyPage;
         if(_loc2_ !== param1)
         {
            this._1968291025funkeyPage = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"funkeyPage",_loc2_,param1));
         }
      }
      
      private function setMouseCursor() : void
      {
         switch(tool)
         {
            case GRABBER:
               cursorManager.setCursor(CursorGrabClass,2,-16,-16);
               break;
            case ERASER:
               cursorManager.setCursor(CursorEraseClass,2,-16,-16);
               break;
            case FLIPPER:
               cursorManager.setCursor(CursorFlipClass,2,-16,-16);
               break;
            default:
               cursorManager.removeAllCursors();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get collectablesPage() : Canvas
      {
         return this._1598580382collectablesPage;
      }
      
      public function ___FunkeysGamekitApp_Accordion1_rollOver(param1:MouseEvent) : void
      {
         pushHelp("Drag stuff into your game.");
      }
      
      [Bindable(event="propertyChange")]
      public function get obstaclesList() : ObjectTileList
      {
         return this._1321878146obstaclesList;
      }
      
      public function __testPage_hide(param1:FlexEvent) : void
      {
         popHelp();
      }
      
      [Bindable(event="propertyChange")]
      public function get freezeButton() : Button
      {
         return this._369410217freezeButton;
      }
      
      public function __portalButton_click(param1:MouseEvent) : void
      {
         facade.sendNotification(ApplicationFacade.QUIT_GAME);
      }
      
      [Bindable(event="propertyChange")]
      public function get destroyGoalRadioButton() : RadioButton
      {
         return this._1947209056destroyGoalRadioButton;
      }
      
      public function playSfx(param1:SoundResource, param2:int = 0, param3:Number = 1) : void
      {
         trace("Playing sfx",param1.id,param2,param3);
         stopSfx(param1);
         if(Boolean(param1) && Boolean(param1.sound))
         {
            sfxChannels[param1] = param1.sound.play(0,param2,new SoundTransform(param3));
         }
      }
      
      public function ___FunkeysGamekitApp_Application1_enterFrame(param1:Event) : void
      {
         stealKeyboardFocus();
      }
      
      public function set mapSizesRepeater(param1:Repeater) : void
      {
         var _loc2_:Object = this._1059402302mapSizesRepeater;
         if(_loc2_ !== param1)
         {
            this._1059402302mapSizesRepeater = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mapSizesRepeater",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bigPictureButton() : Button
      {
         return this._1732381872bigPictureButton;
      }
      
      public function __grabberButton_click(param1:MouseEvent) : void
      {
         facade.sendNotification(ApplicationFacade.GRABBER_TOOL);
         playSfx(sfxButtonClick,0,sfxVolume);
      }
      
      public function __topLevelNav_change(param1:IndexChangedEvent) : void
      {
         playSfx(sfxButtonClick,0,sfxVolume);
      }
      
      public function __gameWindow_rollOut(param1:MouseEvent) : void
      {
         clearMouseCursor();
      }
      
      public function set selectedMapSize(param1:int) : void
      {
         RadioButton(mapSizeRadioButtons[param1]).selected = true;
      }
      
      public function set restartButton(param1:Button) : void
      {
         var _loc2_:Object = this._1287607775restartButton;
         if(_loc2_ !== param1)
         {
            this._1287607775restartButton = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"restartButton",_loc2_,param1));
         }
      }
      
      public function __eraserButton_click(param1:MouseEvent) : void
      {
         facade.sendNotification(ApplicationFacade.ERASER_TOOL);
         playSfx(sfxButtonClick,0,sfxVolume);
      }
      
      public function __mapBackgroundsList_change(param1:ListEvent) : void
      {
         facade.sendNotification(ApplicationFacade.CHANGE_SCENE_BACKGROUND,mapBackgroundsList.selectedItem);
         playSfx(sfxButtonClick,0,sfxVolume);
      }
      
      public function set resetButton(param1:Button) : void
      {
         var _loc2_:Object = this._1258309279resetButton;
         if(_loc2_ !== param1)
         {
            this._1258309279resetButton = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"resetButton",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get grabThumbButton() : Button
      {
         return this._601652548grabThumbButton;
      }
      
      public function set sceneSizes(param1:ArrayCollection) : void
      {
         var _loc2_:Object = this._2069204838sceneSizes;
         if(_loc2_ !== param1)
         {
            this._2069204838sceneSizes = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sceneSizes",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get collectablesList() : ObjectTileList
      {
         return this._1598469293collectablesList;
      }
      
      [Bindable(event="propertyChange")]
      public function get fadeIn() : Fade
      {
         return this._1282133823fadeIn;
      }
      
      private function _FunkeysGamekitApp_Fade2_i() : Fade
      {
         var _loc1_:Fade = new Fade();
         fadeIn = _loc1_;
         _loc1_.alphaFrom = 0;
         _loc1_.alphaTo = 1;
         return _loc1_;
      }
      
      public function __resetButton_rollOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      public function __mapPage_hide(param1:FlexEvent) : void
      {
         popHelp();
      }
      
      [Bindable(event="propertyChange")]
      public function get hazardsPage() : Canvas
      {
         return this._1364248784hazardsPage;
      }
      
      public function __destroyGoalRadioButton_rollOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      [Bindable(event="propertyChange")]
      public function get eraserButton() : Button
      {
         return this._2094809890eraserButton;
      }
      
      [Bindable(event="propertyChange")]
      public function get hazardsList() : ObjectTileList
      {
         return this._1364137695hazardsList;
      }
      
      public function set collectGoalRadioButton(param1:RadioButton) : void
      {
         var _loc2_:Object = this._1788105872collectGoalRadioButton;
         if(_loc2_ !== param1)
         {
            this._1788105872collectGoalRadioButton = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"collectGoalRadioButton",_loc2_,param1));
         }
      }
      
      public function __bigPictureButton_rollOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      [Bindable(event="propertyChange")]
      public function get helpLine() : TextArea
      {
         return this._790009131helpLine;
      }
      
      public function set obstaclesPage(param1:Canvas) : void
      {
         var _loc2_:Object = this._1321989235obstaclesPage;
         if(_loc2_ !== param1)
         {
            this._1321989235obstaclesPage = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"obstaclesPage",_loc2_,param1));
         }
      }
      
      public function set topLevelNav(param1:PatchedTabNavigator) : void
      {
         var _loc2_:Object = this._969558156topLevelNav;
         if(_loc2_ !== param1)
         {
            this._969558156topLevelNav = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"topLevelNav",_loc2_,param1));
         }
      }
      
      public function ___FunkeysGamekitApp_Accordion1_rollOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      public function __collectDestroyGoalRadioButton_rollOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      private function onGameOver(param1:Event) : void
      {
         facade.sendNotification(ApplicationFacade.GAME_OVER_LOSE);
      }
      
      [Bindable(event="propertyChange")]
      public function get captureAllKeystrokes() : Boolean
      {
         return this._1639054121captureAllKeystrokes;
      }
      
      [Bindable(event="propertyChange")]
      public function get viewStack() : ViewStack
      {
         return this._1584105757viewStack;
      }
      
      public function __grabThumbButton_rollOver(param1:MouseEvent) : void
      {
         pushHelp("Snap a picture of your game.");
      }
      
      public function set collectDestroyGoalRadioButton(param1:RadioButton) : void
      {
         var _loc2_:Object = this._1338270826collectDestroyGoalRadioButton;
         if(_loc2_ !== param1)
         {
            this._1338270826collectDestroyGoalRadioButton = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"collectDestroyGoalRadioButton",_loc2_,param1));
         }
      }
      
      public function __goalPage_show(param1:FlexEvent) : void
      {
         facade.sendNotification(ApplicationFacade.SHOW_GOAL_PAGE);
         pushHelp("Choose a goal for your game.");
      }
      
      [Bindable(event="propertyChange")]
      public function get sceneBackgrounds() : ArrayCollection
      {
         return this._2082492633sceneBackgrounds;
      }
      
      public function __collectGoalRadioButton_rollOver(param1:MouseEvent) : void
      {
         pushHelp("Player\'s goal: Arrive at the finish line, but collect all the good stuff first!");
      }
      
      [Bindable(event="propertyChange")]
      public function get loadingScreen() : Canvas
      {
         return this._459583688loadingScreen;
      }
      
      [Bindable(event="propertyChange")]
      public function get flipperButton() : Button
      {
         return this._413787362flipperButton;
      }
      
      public function __mapSizesGroup_change(param1:Event) : void
      {
         changeMapSize();
      }
      
      [Bindable(event="propertyChange")]
      public function get sceneGoals() : ArrayCollection
      {
         return this._2058277524sceneGoals;
      }
      
      public function __objectsList_mouseOver(param1:MouseEvent) : void
      {
         if(param1.target is ObjectTile)
         {
            pushHelp(Resource(param1.target.data).label + ": " + Resource(param1.target.data).description);
         }
      }
      
      public function __collectDestroyGoalRadioButton_rollOver(param1:MouseEvent) : void
      {
         pushHelp("Player\'s goal: Arrive at the finish line, but collect all of the good stuff and defeat all the bad guys first!");
      }
      
      [Bindable(event="propertyChange")]
      public function get saveButton() : Button
      {
         return this._584254223saveButton;
      }
      
      private function init() : void
      {
         trace("FunkeysGamekitApp init");
         trace("SystemManager",systemManager);
         trace("SystemManager.stage",systemManager.stage);
         trace("SystemManager.useSWFBridge",systemManager.useSWFBridge());
         trace("CursorManager",cursorManager);
         trace("LayoutManager",LayoutManager.getInstance());
         facade.startup(this);
      }
      
      private function _FunkeysGamekitApp_Fade1_i() : Fade
      {
         var _loc1_:Fade = new Fade();
         fadeOut = _loc1_;
         _loc1_.alphaFrom = 1;
         _loc1_.alphaTo = 0;
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get gameThumb() : Image
      {
         return this._990649604gameThumb;
      }
      
      public function __destroyGoalRadioButton_click(param1:MouseEvent) : void
      {
         facade.sendNotification(ApplicationFacade.CHANGE_SCENE_GOAL,2);
         playSfx(sfxButtonClick,0,sfxVolume);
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
      
      public function __bigPictureButton_click(param1:MouseEvent) : void
      {
         facade.sendNotification(bigPictureButton.selected ? ApplicationFacade.SHOW_BIG_PICTURE : ApplicationFacade.HIDE_BIG_PICTURE);
         playSfx(sfxButtonClick,0,sfxVolume);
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
      
      private function set latestThumb(param1:Bitmap) : void
      {
         var _loc2_:Object = this._425184911latestThumb;
         if(_loc2_ !== param1)
         {
            this._425184911latestThumb = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"latestThumb",_loc2_,param1));
         }
      }
      
      public function set obstaclesList(param1:ObjectTileList) : void
      {
         var _loc2_:Object = this._1321878146obstaclesList;
         if(_loc2_ !== param1)
         {
            this._1321878146obstaclesList = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"obstaclesList",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get mapSizeRadioButtons() : Array
      {
         return this._1403072733mapSizeRadioButtons;
      }
      
      private function onGameWindowDragDrop(param1:DragEvent) : void
      {
         var _loc2_:Resource = null;
         var _loc3_:ObjectResource = null;
         var _loc4_:Point = null;
         var _loc5_:GamekitProxy = null;
         if(param1.dragSource.hasFormat("resource"))
         {
            _loc2_ = Resource(param1.dragSource.dataForFormat("resource"));
            if(_loc2_ is ObjectResource)
            {
               _loc3_ = ObjectResource(_loc2_);
               _loc4_ = new Point(param1.localX,param1.localY);
               _loc4_ = DisplayObject(param1.target).localToGlobal(_loc4_);
               _loc4_ = gameWindow.gameEngine.sceneManager.sceneView.globalToLocal(_loc4_);
               _loc5_ = facade.retrieveProxy(GamekitProxy.NAME) as GamekitProxy;
               _loc5_.stampInstance(_loc3_,_loc4_.x,_loc4_.y);
            }
            else if(_loc2_ is BackgroundResource)
            {
               facade.sendNotification(ApplicationFacade.CHANGE_SCENE_BACKGROUND,_loc2_);
            }
         }
      }
      
      public function __grabThumbButton_rollOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      public function __restartButton_rollOver(param1:MouseEvent) : void
      {
         pushHelp("Restart your game from the beginning.");
      }
      
      public function set tool(param1:String) : void
      {
         var _loc2_:Object = this._3565976tool;
         if(_loc2_ !== param1)
         {
            this._3565976tool = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tool",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get portalButton() : Button
      {
         return this._156408510portalButton;
      }
      
      public function set sceneGoals(param1:ArrayCollection) : void
      {
         var _loc2_:Object = this._2058277524sceneGoals;
         if(_loc2_ !== param1)
         {
            this._2058277524sceneGoals = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sceneGoals",_loc2_,param1));
         }
      }
      
      public function __funkeyList_mouseOver(param1:MouseEvent) : void
      {
         if(param1.target is ObjectTile)
         {
            pushHelp(Resource(param1.target.data).label + ": " + Resource(param1.target.data).description);
         }
      }
      
      private function popHelp() : void
      {
         if(helpStack.length > 1)
         {
            helpStack.pop();
         }
         helpLine.text = helpStack[helpStack.length - 1];
      }
      
      [Bindable(event="propertyChange")]
      public function get pauseButton() : Button
      {
         return this._2003593416pauseButton;
      }
      
      public function set collectablesPage(param1:Canvas) : void
      {
         var _loc2_:Object = this._1598580382collectablesPage;
         if(_loc2_ !== param1)
         {
            this._1598580382collectablesPage = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"collectablesPage",_loc2_,param1));
         }
      }
      
      public function __eraserButton_rollOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      public function __goalPage_hide(param1:FlexEvent) : void
      {
         popHelp();
      }
      
      public function __pauseButton_rollOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      [Bindable(event="propertyChange")]
      public function get funkeyList() : ObjectTileList
      {
         return this._1968402114funkeyList;
      }
      
      public function __grabberButton_rollOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      private function handleObjectInstanceClicked(param1:GameWindowEvent) : void
      {
         var _loc2_:GamekitProxy = facade.retrieveProxy(GamekitProxy.NAME) as GamekitProxy;
         switch(tool)
         {
            case ERASER:
               _loc2_.eraseInstance(param1.objectInstance);
               playSfx(sfxGameObjectRemoved,0,sfxVolume);
               break;
            case FLIPPER:
               _loc2_.flipInstance(param1.objectInstance);
               playSfx(sfxGameObjectFlipped,0,sfxVolume);
         }
      }
      
      private function captureKeyboard() : void
      {
         systemManager.addEventListener(KeyboardEvent.KEY_DOWN,handleKeyboard,false);
         systemManager.addEventListener(KeyboardEvent.KEY_UP,handleKeyboard,false);
         systemManager.addEventListener(KeyboardEvent.KEY_DOWN,handleKeyboard,true);
         systemManager.addEventListener(KeyboardEvent.KEY_UP,handleKeyboard,true);
      }
      
      public function set destroyGoalRadioButton(param1:RadioButton) : void
      {
         var _loc2_:Object = this._1947209056destroyGoalRadioButton;
         if(_loc2_ !== param1)
         {
            this._1947209056destroyGoalRadioButton = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"destroyGoalRadioButton",_loc2_,param1));
         }
      }
      
      public function set mainApp(param1:Canvas) : void
      {
         var _loc2_:Object = this._830993832mainApp;
         if(_loc2_ !== param1)
         {
            this._830993832mainApp = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainApp",_loc2_,param1));
         }
      }
      
      private function onGameWindowDragEnter(param1:DragEvent) : void
      {
         if(param1.dragSource.hasFormat("resource"))
         {
            DragManager.acceptDragDrop(gameWindow);
         }
      }
      
      public function __flipperButton_rollOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      private function _FunkeysGamekitApp_ClassFactory1_c() : ClassFactory
      {
         var _loc1_:ClassFactory = new ClassFactory();
         _loc1_.generator = FunkeysGamekitApp_inlineComponent1;
         _loc1_.properties = {"outerDocument":this};
         return _loc1_;
      }
      
      public function __eraserButton_rollOver(param1:MouseEvent) : void
      {
         pushHelp("Erase stuff from your game.");
      }
      
      [Bindable(event="propertyChange")]
      public function get funkeyPage() : Canvas
      {
         return this._1968291025funkeyPage;
      }
      
      public function ___FunkeysGamekitApp_Accordion1_change(param1:IndexChangedEvent) : void
      {
         playSfx(sfxButtonClick,0,sfxVolume);
      }
      
      public function set collectablesList(param1:ObjectTileList) : void
      {
         var _loc2_:Object = this._1598469293collectablesList;
         if(_loc2_ !== param1)
         {
            this._1598469293collectablesList = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"collectablesList",_loc2_,param1));
         }
      }
      
      private function onTabNavCreationComplete() : void
      {
         var _loc2_:Button = null;
         var _loc3_:Canvas = null;
         var _loc4_:uint = 0;
         var _loc5_:Shape = null;
         var _loc6_:Point = null;
         var _loc1_:int = 0;
         while(_loc1_ < topLevelNav.numChildren)
         {
            _loc2_ = topLevelNav.getTabAt(_loc1_);
            _loc3_ = topLevelNav.getChildAt(_loc1_) as Canvas;
            _loc4_ = StyleManager.getColorName(UIComponent(_loc3_.getChildAt(0)).getStyle("backgroundColor"));
            _loc5_ = new Shape();
            _loc5_.blendMode = "multiply";
            _loc5_.graphics.beginFill(_loc4_);
            _loc5_.graphics.drawRoundRectComplex(0,0,_loc2_.width,_loc2_.height,10,10,0,0);
            _loc5_.graphics.endFill();
            _loc6_ = new Point(_loc2_.x,_loc2_.y);
            _loc6_ = _loc2_.parent.localToGlobal(_loc6_);
            _loc6_ = topLevelNav.globalToLocal(_loc6_);
            _loc5_.x = _loc6_.x;
            _loc5_.y = _loc6_.y;
            topLevelNav.rawChildren.addChild(_loc5_);
            _loc1_++;
         }
      }
      
      public function startGameWindowPulseEffect() : void
      {
         gameWindow.gameEngine.gameView.addEventListener(Event.ENTER_FRAME,onGameWindowEnterFrame);
         gameWindow.gameEngine.gameView.filters = [new GlowFilter(PULSE_COLOR,PULSE_ALPHA,PULSE_MIN_SIZE,PULSE_MIN_SIZE,2,1,true)];
         pulsePlayback = 0;
         pulseInc = PULSE_SPEED;
      }
      
      [Bindable(event="propertyChange")]
      public function get resetButton() : Button
      {
         return this._1258309279resetButton;
      }
      
      private function _FunkeysGamekitApp_RadioButtonGroup1_i() : RadioButtonGroup
      {
         var _loc1_:RadioButtonGroup = new RadioButtonGroup();
         mapSizesGroup = _loc1_;
         _loc1_.addEventListener("change",__mapSizesGroup_change);
         _loc1_.initialized(this,"mapSizesGroup");
         return _loc1_;
      }
      
      public function __arriveGoalRadioButton_rollOver(param1:MouseEvent) : void
      {
         pushHelp("Player\'s goal: Simply arrive at the finish line!");
      }
      
      public function set bigPictureButton(param1:Button) : void
      {
         var _loc2_:Object = this._1732381872bigPictureButton;
         if(_loc2_ !== param1)
         {
            this._1732381872bigPictureButton = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bigPictureButton",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get collectGoalRadioButton() : RadioButton
      {
         return this._1788105872collectGoalRadioButton;
      }
      
      public function __pauseButton_click(param1:MouseEvent) : void
      {
         facade.sendNotification(ApplicationFacade.PAUSE_SCENE);
         playSfx(sfxButtonClick,0,sfxVolume);
      }
      
      public function set freezeButton(param1:Button) : void
      {
         var _loc2_:Object = this._369410217freezeButton;
         if(_loc2_ !== param1)
         {
            this._369410217freezeButton = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"freezeButton",_loc2_,param1));
         }
      }
      
      public function ___FunkeysGamekitApp_Application1_addedToStage(param1:Event) : void
      {
         captureKeyboard();
      }
      
      public function __resetButton_click(param1:MouseEvent) : void
      {
         facade.sendNotification(ApplicationFacade.RESET_SCENE);
         playSfx(sfxButtonClick,0,sfxVolume);
      }
      
      public function set savePage(param1:Canvas) : void
      {
         var _loc2_:Object = this._2072735316savePage;
         if(_loc2_ !== param1)
         {
            this._2072735316savePage = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"savePage",_loc2_,param1));
         }
      }
      
      private function pushHelp(param1:String) : void
      {
         helpStack.push(param1);
         helpLine.text = param1;
      }
      
      public function __obstaclesList_mouseOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      public function set grabThumbButton(param1:Button) : void
      {
         var _loc2_:Object = this._601652548grabThumbButton;
         if(_loc2_ !== param1)
         {
            this._601652548grabThumbButton = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"grabThumbButton",_loc2_,param1));
         }
      }
      
      public function __gameWindow_dragDrop(param1:DragEvent) : void
      {
         onGameWindowDragDrop(param1);
         playSfx(sfxGameObjectAdded,0,sfxVolume);
      }
      
      public function set testPage(param1:Canvas) : void
      {
         var _loc2_:Object = this._1146912191testPage;
         if(_loc2_ !== param1)
         {
            this._1146912191testPage = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"testPage",_loc2_,param1));
         }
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
      
      private function _FunkeysGamekitApp_bindingExprs() : void
      {
         var _loc1_:* = undefined;
         _loc1_ = fadeIn;
         _loc1_ = fadeOut;
         _loc1_ = [new DropShadowFilter(2,45,0,0.5,8,8,1,BitmapFilterQuality.HIGH)];
         _loc1_ = fadeIn;
         _loc1_ = fadeOut;
         _loc1_ = sceneSizes;
         _loc1_ = mapShapeIcons[SceneSizeVO(mapSizesRepeater.currentItem).id];
         _loc1_ = mapSizesRepeater.currentIndex;
         _loc1_ = gameWindow.gameScaleX;
         _loc1_ = gameWindow.gameScaleX;
         _loc1_ = gameWindow.gameScaleX;
         _loc1_ = gameWindow.gameScaleX;
         _loc1_ = gameWindow.gameScaleX;
         _loc1_ = latestThumb;
         _loc1_ = textSaveName.text.length > 0;
         _loc1_ = tool == GRABBER && !gameWindow.goalsEnabled;
         _loc1_ = tool == GRABBER && !gameWindow.goalsEnabled;
         _loc1_ = gameWindow;
         _loc1_ = gameWindow.goalsEnabled;
         _loc1_ = helpLine.text.length < 72 ? 16 : 12;
      }
      
      [Bindable(event="propertyChange")]
      public function get mapSizesGroup() : RadioButtonGroup
      {
         return this._930549879mapSizesGroup;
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
      
      public function __gameWindow_creationComplete(param1:FlexEvent) : void
      {
         initGameWindow();
      }
      
      override public function initialize() : void
      {
         var bindings:Array;
         var watchers:Array;
         var i:uint;
         var target:FunkeysGamekitApp = null;
         var watcherSetupUtilClass:Object = null;
         mx_internal::setDocumentDescriptor(_documentDescriptor_);
         bindings = _FunkeysGamekitApp_bindingsSetup();
         watchers = [];
         target = this;
         if(_watcherSetupUtil == null)
         {
            watcherSetupUtilClass = getDefinitionByName("_FunkeysGamekitAppWatcherSetupUtil");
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
      
      public function __mapSizeRadioButtons_click(param1:MouseEvent) : void
      {
         playSfx(sfxButtonClick,0,sfxVolume);
      }
      
      public function __arriveGoalRadioButton_rollOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      public function __collectDestroyGoalRadioButton_click(param1:MouseEvent) : void
      {
         facade.sendNotification(ApplicationFacade.CHANGE_SCENE_GOAL,3);
         playSfx(sfxButtonClick,0,sfxVolume);
      }
      
      public function __flipperButton_rollOver(param1:MouseEvent) : void
      {
         pushHelp("Flip suff in your game so it faces the opposite direction.");
      }
      
      [Bindable(event="propertyChange")]
      public function get topLevelNav() : PatchedTabNavigator
      {
         return this._969558156topLevelNav;
      }
      
      public function __collectGoalRadioButton_rollOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      public function set objectsList(param1:ObjectTileList) : void
      {
         var _loc2_:Object = this._1259913262objectsList;
         if(_loc2_ !== param1)
         {
            this._1259913262objectsList = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"objectsList",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get fadeOut() : Fade
      {
         return this._1091436750fadeOut;
      }
      
      public function set hazardsPage(param1:Canvas) : void
      {
         var _loc2_:Object = this._1364248784hazardsPage;
         if(_loc2_ !== param1)
         {
            this._1364248784hazardsPage = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hazardsPage",_loc2_,param1));
         }
      }
      
      public function __hazardsList_mouseOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      public function __restartButton_rollOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      [Bindable(event="propertyChange")]
      public function get savePage() : Canvas
      {
         return this._2072735316savePage;
      }
      
      private function changeMapSize() : void
      {
         Alert.show("Changing the map shape will clear your game.","Warning",Alert.YES | Alert.NO,this,onChangeMapSizeConfirmClose);
      }
      
      public function set captureAllKeystrokes(param1:Boolean) : void
      {
         var _loc2_:Object = this._1639054121captureAllKeystrokes;
         if(_loc2_ !== param1)
         {
            this._1639054121captureAllKeystrokes = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"captureAllKeystrokes",_loc2_,param1));
         }
      }
      
      public function __textSaveName_focusIn(param1:FocusEvent) : void
      {
         captureAllKeystrokes = false;
      }
      
      public function set mapSizesGroup(param1:RadioButtonGroup) : void
      {
         var _loc2_:Object = this._930549879mapSizesGroup;
         if(_loc2_ !== param1)
         {
            this._930549879mapSizesGroup = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mapSizesGroup",_loc2_,param1));
         }
      }
      
      public function __obstaclesList_mouseOver(param1:MouseEvent) : void
      {
         if(param1.target is ObjectTile)
         {
            pushHelp(Resource(param1.target.data).label + ": " + Resource(param1.target.data).description);
         }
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
      
      public function __buildPage_show(param1:FlexEvent) : void
      {
         facade.sendNotification(ApplicationFacade.SHOW_BUILD_PAGE);
         pushHelp("Build your game!");
      }
      
      public function get selectedObject() : ObjectResource
      {
         return _selectedObject;
      }
      
      public function set grabberButton(param1:Button) : void
      {
         var _loc2_:Object = this._376370133grabberButton;
         if(_loc2_ !== param1)
         {
            this._376370133grabberButton = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"grabberButton",_loc2_,param1));
         }
      }
      
      public function set hazardsList(param1:ObjectTileList) : void
      {
         var _loc2_:Object = this._1364137695hazardsList;
         if(_loc2_ !== param1)
         {
            this._1364137695hazardsList = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hazardsList",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set selectedObject(param1:ObjectResource) : void
      {
         var _loc2_:Object = this.selectedObject;
         if(_loc2_ !== param1)
         {
            this._1729356218selectedObject = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"selectedObject",_loc2_,param1));
         }
      }
      
      public function set pauseButton(param1:Button) : void
      {
         var _loc2_:Object = this._2003593416pauseButton;
         if(_loc2_ !== param1)
         {
            this._2003593416pauseButton = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"pauseButton",_loc2_,param1));
         }
      }
      
      public function set eraserButton(param1:Button) : void
      {
         var _loc2_:Object = this._2094809890eraserButton;
         if(_loc2_ !== param1)
         {
            this._2094809890eraserButton = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"eraserButton",_loc2_,param1));
         }
      }
      
      public function stopGameWindowPulseEffect() : void
      {
         gameWindow.gameEngine.gameView.filters = [];
         gameWindow.gameEngine.gameView.removeEventListener(Event.ENTER_FRAME,onGameWindowEnterFrame);
      }
      
      private function clearMouseCursor() : void
      {
         cursorManager.removeAllCursors();
      }
      
      public function __bigPictureButton_rollOver(param1:MouseEvent) : void
      {
         pushHelp("Zoom out to see your whole game.");
      }
      
      public function __destroyGoalRadioButton_rollOver(param1:MouseEvent) : void
      {
         pushHelp("Player\'s goal: Arrive at the finish line, but defeat all of the bad guys first!");
      }
      
      [Bindable(event="propertyChange")]
      public function get tool() : String
      {
         return this._3565976tool;
      }
      
      public function set flipperButton(param1:Button) : void
      {
         var _loc2_:Object = this._413787362flipperButton;
         if(_loc2_ !== param1)
         {
            this._413787362flipperButton = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flipperButton",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get grabberButton() : Button
      {
         return this._376370133grabberButton;
      }
      
      public function __savePage_show(param1:FlexEvent) : void
      {
         facade.sendNotification(ApplicationFacade.SHOW_SAVE_PAGE);
         pushHelp("Save your creation?");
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
      
      private function initGameWindow() : void
      {
         gameWindow.gameEngine.addEventListener("gameOver",onGameOver);
         gameWindow.gameEngine.addEventListener("youWin",onYouWin);
      }
      
      [Bindable(event="propertyChange")]
      public function get mainApp() : Canvas
      {
         return this._830993832mainApp;
      }
      
      public function __collectablesList_mouseOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      [Bindable(event="propertyChange")]
      public function get objectsPage() : Canvas
      {
         return this._1259802173objectsPage;
      }
      
      public function set objectsPage(param1:Canvas) : void
      {
         var _loc2_:Object = this._1259802173objectsPage;
         if(_loc2_ !== param1)
         {
            this._1259802173objectsPage = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"objectsPage",_loc2_,param1));
         }
      }
      
      public function set sceneBackgrounds(param1:ArrayCollection) : void
      {
         var _loc2_:Object = this._2082492633sceneBackgrounds;
         if(_loc2_ !== param1)
         {
            this._2082492633sceneBackgrounds = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sceneBackgrounds",_loc2_,param1));
         }
      }
      
      public function __collectablesList_mouseOver(param1:MouseEvent) : void
      {
         if(param1.target is ObjectTile)
         {
            pushHelp(Resource(param1.target.data).label + ": " + Resource(param1.target.data).description);
         }
      }
      
      public function __resetButton_rollOver(param1:MouseEvent) : void
      {
         pushHelp("Reset all the stuff in your game to the start.");
      }
      
      public function set helpLine(param1:TextArea) : void
      {
         var _loc2_:Object = this._790009131helpLine;
         if(_loc2_ !== param1)
         {
            this._790009131helpLine = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"helpLine",_loc2_,param1));
         }
      }
      
      public function __collectGoalRadioButton_click(param1:MouseEvent) : void
      {
         facade.sendNotification(ApplicationFacade.CHANGE_SCENE_GOAL,1);
         playSfx(sfxButtonClick,0,sfxVolume);
      }
      
      public function __freezeButton_rollOut(param1:MouseEvent) : void
      {
         popHelp();
      }
      
      [Bindable(event="propertyChange")]
      public function get objectsList() : ObjectTileList
      {
         return this._1259913262objectsList;
      }
      
      public function __grabberButton_rollOver(param1:MouseEvent) : void
      {
         pushHelp("Grab stuff in you game to move it around.");
      }
      
      private function onYouWin(param1:Event) : void
      {
         facade.sendNotification(ApplicationFacade.GAME_OVER_WIN);
      }
   }
}

