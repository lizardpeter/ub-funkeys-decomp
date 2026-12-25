package
{
   import mx.core.IFlexModuleFactory;
   import mx.skins.halo.ButtonBarButtonSkin;
   import mx.styles.CSSStyleDeclaration;
   import mx.styles.StyleManager;
   
   public class _ButtonBarButtonStyle
   {
      
      public function _ButtonBarButtonStyle()
      {
         super();
      }
      
      public static function init(param1:IFlexModuleFactory) : void
      {
         var fbs:IFlexModuleFactory = param1;
         var style:CSSStyleDeclaration = StyleManager.getStyleDeclaration("ButtonBarButton");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration("ButtonBarButton",style,false);
         }
         if(style.defaultFactory == null)
         {
            style.defaultFactory = function():void
            {
               this.skin = ButtonBarButtonSkin;
               this.selectedDownSkin = null;
               this.selectedUpSkin = null;
               this.selectedOverSkin = null;
               this.upSkin = null;
               this.overSkin = null;
               this.horizontalGap = 1;
               this.downSkin = null;
               this.selectedDisabledSkin = null;
               this.disabledSkin = null;
            };
         }
      }
   }
}

