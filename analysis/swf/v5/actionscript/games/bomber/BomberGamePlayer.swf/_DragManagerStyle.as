package
{
   import mx.core.IFlexModuleFactory;
   import mx.skins.halo.DefaultDragImage;
   import mx.styles.CSSStyleDeclaration;
   import mx.styles.StyleManager;
   
   public class _DragManagerStyle
   {
      
      private static var _embed_css_Assets_swf_mx_skins_cursor_DragCopy_1173942308:Class = _DragManagerStyle__embed_css_Assets_swf_mx_skins_cursor_DragCopy_1173942308;
      
      private static var _embed_css_Assets_swf_mx_skins_cursor_DragReject_501850918:Class = _DragManagerStyle__embed_css_Assets_swf_mx_skins_cursor_DragReject_501850918;
      
      private static var _embed_css_Assets_swf_mx_skins_cursor_DragMove_1174170960:Class = _DragManagerStyle__embed_css_Assets_swf_mx_skins_cursor_DragMove_1174170960;
      
      private static var _embed_css_Assets_swf_mx_skins_cursor_DragLink_1174204597:Class = _DragManagerStyle__embed_css_Assets_swf_mx_skins_cursor_DragLink_1174204597;
      
      public function _DragManagerStyle()
      {
         super();
      }
      
      public static function init(param1:IFlexModuleFactory) : void
      {
         var fbs:IFlexModuleFactory = param1;
         var style:CSSStyleDeclaration = StyleManager.getStyleDeclaration("DragManager");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration("DragManager",style,false);
         }
         if(style.defaultFactory == null)
         {
            style.defaultFactory = function():void
            {
               this.rejectCursor = _embed_css_Assets_swf_mx_skins_cursor_DragReject_501850918;
               this.defaultDragImageSkin = DefaultDragImage;
               this.moveCursor = _embed_css_Assets_swf_mx_skins_cursor_DragMove_1174170960;
               this.copyCursor = _embed_css_Assets_swf_mx_skins_cursor_DragCopy_1173942308;
               this.linkCursor = _embed_css_Assets_swf_mx_skins_cursor_DragLink_1174204597;
            };
         }
      }
   }
}

