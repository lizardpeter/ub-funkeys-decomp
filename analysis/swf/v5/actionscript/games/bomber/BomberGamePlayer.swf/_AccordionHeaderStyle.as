package
{
   import mx.core.IFlexModuleFactory;
   import mx.skins.halo.AccordionHeaderSkin;
   import mx.styles.CSSStyleDeclaration;
   import mx.styles.StyleManager;
   
   public class _AccordionHeaderStyle
   {
      
      public function _AccordionHeaderStyle()
      {
         super();
      }
      
      public static function init(param1:IFlexModuleFactory) : void
      {
         var fbs:IFlexModuleFactory = param1;
         var style:CSSStyleDeclaration = StyleManager.getStyleDeclaration("AccordionHeader");
         if(!style)
         {
            style = new CSSStyleDeclaration();
            StyleManager.setStyleDeclaration("AccordionHeader",style,false);
         }
         if(style.defaultFactory == null)
         {
            style.defaultFactory = function():void
            {
               this.skin = AccordionHeaderSkin;
               this.paddingLeft = 5;
               this.fontWeight = "bold";
               this.upSkin = null;
               this.fontSize = "10";
               this.overSkin = null;
               this.paddingBottom = 0;
               this.selectedDisabledSkin = null;
               this.paddingTop = 0;
               this.textAlign = "left";
               this.selectedDownSkin = null;
               this.selectedUpSkin = null;
               this.paddingRight = 5;
               this.selectedOverSkin = null;
               this.downSkin = null;
               this.horizontalGap = 2;
               this.disabledSkin = null;
            };
         }
      }
   }
}

