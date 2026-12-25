package com.mockingbirdgames.funkeysapp.view.controls
{
   import flash.events.MouseEvent;
   import mx.containers.TabNavigator;
   import mx.core.UIComponent;
   import mx.events.FlexEvent;
   
   public class PatchedTabNavigator extends TabNavigator
   {
      
      public function PatchedTabNavigator()
      {
         super();
         addEventListener(FlexEvent.CREATION_COMPLETE,onCreationComplete);
      }
      
      private function onCreationComplete(param1:FlexEvent) : void
      {
         (tabBar.getChildAt(tabBar.selectedIndex) as UIComponent).dispatchEvent(new MouseEvent(MouseEvent.ROLL_OVER));
         removeEventListener(FlexEvent.CREATION_COMPLETE,onCreationComplete);
      }
   }
}

