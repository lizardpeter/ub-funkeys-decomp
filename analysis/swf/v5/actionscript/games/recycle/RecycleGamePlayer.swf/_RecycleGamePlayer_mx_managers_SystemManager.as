package
{
   import flash.system.ApplicationDomain;
   import mx.core.EmbeddedFontRegistry;
   import mx.core.IFlexModule;
   import mx.core.IFlexModuleFactory;
   import mx.managers.SystemManager;
   
   [SWF(width="800",height="600",backgroundColor="#808080",frameRate="24")]
   public class _RecycleGamePlayer_mx_managers_SystemManager extends SystemManager implements IFlexModuleFactory
   {
      
      public function _RecycleGamePlayer_mx_managers_SystemManager()
      {
         super();
      }
      
      override public function create(... rest) : Object
      {
         if(rest.length > 0 && !(rest[0] is String))
         {
            return super.create.apply(this,rest);
         }
         var _loc2_:String = rest.length == 0 ? "RecycleGamePlayer" : String(rest[0]);
         var _loc3_:Class = Class(getDefinitionByName(_loc2_));
         if(!_loc3_)
         {
            return null;
         }
         var _loc4_:Object = new _loc3_();
         if(_loc4_ is IFlexModule)
         {
            IFlexModule(_loc4_).moduleFactory = this;
         }
         if(rest.length == 0)
         {
            EmbeddedFontRegistry.registerFonts(info()["fonts"],this);
         }
         return _loc4_;
      }
      
      override public function info() : Object
      {
         return {
            "compiledLocales":["en_US"],
            "compiledResourceBundleNames":["collections","containers","controls","core","effects","skins","styles"],
            "currentDomain":ApplicationDomain.currentDomain,
            "fonts":{"Kid Kosmic":{
               "regular":true,
               "bold":true,
               "italic":false,
               "boldItalic":false
            }},
            "layout":"absolute",
            "mainClassName":"RecycleGamePlayer",
            "mixins":["_RecycleGamePlayer_FlexInit","_alertButtonStyleStyle","_ControlBarStyle","_ScrollBarStyle","_TabBarStyle","_activeTabStyleStyle","_TabStyle","_textAreaHScrollBarStyleStyle","_ToolTipStyle","_DragManagerStyle","_TextAreaStyle","_advancedDataGridStylesStyle","_comboDropdownStyle","_ListBaseStyle","_ProgressBarStyle","_textAreaVScrollBarStyleStyle","_ContainerStyle","_linkButtonStyleStyle","_globalStyle","_windowStatusStyle","_PanelStyle","_windowStylesStyle","_activeButtonStyleStyle","_AccordionHeaderStyle","_errorTipStyle","_richTextEditorTextAreaStyleStyle","_todayStyleStyle","_CursorManagerStyle","_dateFieldPopupStyle","_ButtonBarStyle","_TextInputStyle","_ButtonBarButtonStyle","_TabNavigatorStyle","_plainStyle","_dataGridStylesStyle","_AccordionStyle","_ApplicationStyle","_SWFLoaderStyle","_headerDateTextStyle","_ButtonStyle","_popUpMenuStyle","_AlertStyle","_swatchPanelTextFieldStyle","_opaquePanelStyle","_weekDayStyleStyle","_RadioButtonStyle","_headerDragProxyStyleStyle"
            ,"_TileListStyle","_com_mockingbirdgames_controls_SpriteThumbnailWatcherSetupUtil","_com_mockingbirdgames_controls_TextThumbnailWatcherSetupUtil","_com_mockingbirdgames_controls_BehaviorThumbnailWatcherSetupUtil","_com_mockingbirdgames_controls_SoundThumbnailWatcherSetupUtil","_com_mockingbirdgames_funkeysapp_view_controls_ObjectTileWatcherSetupUtil","_com_mockingbirdgames_funkeysapp_view_controls_GameWindowHudWatcherSetupUtil","_FunkeysGamekitAppWatcherSetupUtil","_FunkeysGamekitApp_inlineComponent1WatcherSetupUtil","_FunkeysGamePlayerWatcherSetupUtil"]
         };
      }
   }
}

