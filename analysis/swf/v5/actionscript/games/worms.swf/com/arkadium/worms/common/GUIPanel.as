package com.arkadium.worms.common
{
   import flash.display.MovieClip;
   
   public class GUIPanel extends MovieClip
   {
      
      private var _sPanelName:String;
      
      public function GUIPanel()
      {
         super();
         _sPanelName = null;
      }
      
      public function registerPanel(param1:GUIPanel, param2:String) : *
      {
         _sPanelName = param2;
         GUIManager(parent).registerPanel(param1,param2);
      }
      
      public function hidePanel() : *
      {
      }
      
      public function showMe(param1:Boolean) : *
      {
         if(param1)
         {
            GUIManager(parent).showPanel(_sPanelName);
         }
         else
         {
            GUIManager(parent).hidePanel(_sPanelName);
         }
      }
      
      public function showPanel() : *
      {
      }
      
      public function getPanelName() : String
      {
         return _sPanelName;
      }
      
      public function onInitialize() : *
      {
      }
   }
}

