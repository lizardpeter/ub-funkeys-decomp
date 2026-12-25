package
{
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
   import mx.core.UIComponentDescriptor;
   import mx.core.mx_internal;
   import mx.skins.halo.ButtonSkin;
   import mx.styles.*;
   
   use namespace mx_internal;
   
   public class RecycleGamePlayer extends FunkeysGamePlayer
   {
      
      mx_internal static var _RecycleGamePlayer_StylesInit_done:Boolean = false;
      
      private var _embed__font_Kid_Kosmic_bold_normal_1307311975:Class = RecycleGamePlayer__embed__font_Kid_Kosmic_bold_normal_1307311975;
      
      private var _embed_css_marble_background_jpg_709708367:Class = RecycleGamePlayer__embed_css_marble_background_jpg_709708367;
      
      private var _embed_css_portal_over_png_931756306:Class = RecycleGamePlayer__embed_css_portal_over_png_931756306;
      
      private var _embed_css_recycle_winner_swf_1817224813:Class = RecycleGamePlayer__embed_css_recycle_winner_swf_1817224813;
      
      private var _embed_css_recycle_collect_destroy_all_png_1435755322:Class = RecycleGamePlayer__embed_css_recycle_collect_destroy_all_png_1435755322;
      
      private var _embed_css_recycle_collect_all_png_1305077917:Class = RecycleGamePlayer__embed_css_recycle_collect_all_png_1305077917;
      
      private var _embed_css_recycle_tab_selected_png_543631266:Class = RecycleGamePlayer__embed_css_recycle_tab_selected_png_543631266;
      
      private var _embed_css_icon_recycle_life_png_868778845:Class = RecycleGamePlayer__embed_css_icon_recycle_life_png_868778845;
      
      private var _embed_css_recycle_destroy_all_png_1704586547:Class = RecycleGamePlayer__embed_css_recycle_destroy_all_png_1704586547;
      
      private var _embed_css_portal_up_png_430714747:Class = RecycleGamePlayer__embed_css_portal_up_png_430714747;
      
      private var _embed_css_recycle_app_background_png_1101943691:Class = RecycleGamePlayer__embed_css_recycle_app_background_png_1101943691;
      
      private var _embed_css_recycle_player_background_png_1324448713:Class = RecycleGamePlayer__embed_css_recycle_player_background_png_1324448713;
      
      private var _embed_css_recycle_tab_up_png_918210594:Class = RecycleGamePlayer__embed_css_recycle_tab_up_png_918210594;
      
      private var _embed_css__assets_icon_clock_png_1849085395:Class = RecycleGamePlayer__embed_css__assets_icon_clock_png_1849085395;
      
      private var _embed__font_Kid_Kosmic_medium_normal_570670743:Class = RecycleGamePlayer__embed__font_Kid_Kosmic_medium_normal_570670743;
      
      private var _embed_css__assets_icon_star_png_1071398583:Class = RecycleGamePlayer__embed_css__assets_icon_star_png_1071398583;
      
      private var _embed_css_portal_down_png_183768508:Class = RecycleGamePlayer__embed_css_portal_down_png_183768508;
      
      private var _documentDescriptor_:UIComponentDescriptor = new UIComponentDescriptor({"type":FunkeysGamePlayer});
      
      private var _embed_css_recycle_arrive_at_png_1479393928:Class = RecycleGamePlayer__embed_css_recycle_arrive_at_png_1479393928;
      
      public function RecycleGamePlayer()
      {
         super();
         mx_internal::_document = this;
         mx_internal::_RecycleGamePlayer_StylesInit();
         this.layout = "absolute";
      }
      
      override public function initialize() : void
      {
         mx_internal::setDocumentDescriptor(_documentDescriptor_);
         super.initialize();
      }
      
      mx_internal function _RecycleGamePlayer_StylesInit() : void
      {
         var style:CSSStyleDeclaration = null;
         var effects:Array = null;
         if(mx_internal::_RecycleGamePlayer_StylesInit_done)
         {
            return;
         }
         mx_internal::_RecycleGamePlayer_StylesInit_done = true;
         style = StyleManager.getStyleDeclaration(".mainApp");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".mainApp",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.backgroundImage = _embed_css_recycle_app_background_png_1101943691;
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
         style = StyleManager.getStyleDeclaration(".destroyAllGoal");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".destroyAllGoal",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.icon = _embed_css_recycle_destroy_all_png_1704586547;
            };
         }
         style = StyleManager.getStyleDeclaration("scoreIcon");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration("scoreIcon",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.backgroundImage = _embed_css__assets_icon_star_png_1071398583;
            };
         }
         style = StyleManager.getStyleDeclaration("Alert");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration("Alert",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.fontSize = 14;
               this.buttonStyleName = "alertButton";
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
         style = StyleManager.getStyleDeclaration("ProgressBar");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration("ProgressBar",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.borderColor = 3623512;
               this.textAlign = "center";
               this.fontWeight = "bold";
               this.trackHeight = 24;
               this.barColor = 16750899;
            };
         }
         style = StyleManager.getStyleDeclaration("Application");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration("Application",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.color = 0;
               this.textRollOverColor = 16777215;
               this.backgroundImage = _embed_css_marble_background_jpg_709708367;
               this.themeColor = 4717894;
               this.backgroundColor = 3623512;
               this.fontFamily = "Kid Kosmic";
            };
         }
         style = StyleManager.getStyleDeclaration("clockIcon");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration("clockIcon",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.backgroundImage = _embed_css__assets_icon_clock_png_1849085395;
            };
         }
         style = StyleManager.getStyleDeclaration(".arriveAtGoal");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".arriveAtGoal",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.icon = _embed_css_recycle_arrive_at_png_1479393928;
            };
         }
         style = StyleManager.getStyleDeclaration("RadioButton");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration("RadioButton",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.skin = ButtonSkin;
            };
         }
         style = StyleManager.getStyleDeclaration("Accordion");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration("Accordion",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.backgroundAlpha = 0;
               this.headerStyleName = "accordionHeader";
            };
         }
         style = StyleManager.getStyleDeclaration(".savePageBackground");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".savePageBackground",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.backgroundColor = 16777215;
            };
         }
         style = StyleManager.getStyleDeclaration("GameWindowHud");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration("GameWindowHud",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.color = 16777215;
            };
         }
         style = StyleManager.getStyleDeclaration(".buildPageBackground");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".buildPageBackground",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.backgroundColor = 8289918;
            };
         }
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
               this.skin = _embed_css_recycle_tab_selected_png_543631266;
               this.color = 16777215;
               this.upSkin = _embed_css_recycle_tab_up_png_918210594;
               this.fontSize = 14;
               this.overSkin = _embed_css_recycle_tab_up_png_918210594;
            };
         }
         style = StyleManager.getStyleDeclaration(".playerApp");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".playerApp",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.backgroundImage = _embed_css_recycle_player_background_png_1324448713;
            };
         }
         style = StyleManager.getStyleDeclaration(".mapPageBackground");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".mapPageBackground",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.backgroundColor = 13408512;
            };
         }
         style = StyleManager.getStyleDeclaration(".testPageBackground");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".testPageBackground",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.backgroundColor = 7732750;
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
         style = StyleManager.getStyleDeclaration(".collectAllGoal");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".collectAllGoal",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.icon = _embed_css_recycle_collect_all_png_1305077917;
            };
         }
         style = StyleManager.getStyleDeclaration(".collectDestroyAllGoal");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".collectDestroyAllGoal",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.icon = _embed_css_recycle_collect_destroy_all_png_1435755322;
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
         style = StyleManager.getStyleDeclaration(".lifeIcon");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".lifeIcon",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.backgroundImage = _embed_css_icon_recycle_life_png_868778845;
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
         style = StyleManager.getStyleDeclaration("GameWindow");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration("GameWindow",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.gameOverWinMovie = _embed_css_recycle_winner_swf_1817224813;
            };
         }
         style = StyleManager.getStyleDeclaration(".goalPageBackground");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration(".goalPageBackground",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.backgroundColor = 16662530;
            };
         }
         style = StyleManager.getStyleDeclaration("ObjectTileList");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration("ObjectTileList",style,false);
         }
         if(style.factory == null)
         {
            style.factory = function():void
            {
               this.backgroundAlpha = 0.6;
               this.backgroundColor = 16777215;
            };
         }
         StyleManager.mx_internal::initProtoChainRoots();
      }
   }
}

