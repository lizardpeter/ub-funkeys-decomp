package com.arkadium.worms.game
{
   import com.arkadium.worms.common.EventManager;
   import com.arkadium.worms.common.GUIPanel;
   import com.arkadium.worms.common.ProjectEvent;
   import flash.display.SimpleButton;
   import flash.events.*;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import flash.xml.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol367")]
   public class IntroPanel extends GUIPanel
   {
      
      public var _sdtIntroField:TextField;
      
      public var _sbtStart:SimpleButton;
      
      public var _sbtVOBtn:SimpleButton;
      
      public function IntroPanel()
      {
         super();
         super.registerPanel(this,"INTRO_PANEL");
      }
      
      internal function onRestartIntro(param1:ProjectEvent) : void
      {
         parseXML();
      }
      
      internal function onStartIntro(param1:ProjectEvent) : void
      {
         startIntro();
      }
      
      internal function startIntro() : *
      {
         _sdtIntroField.text = "This is the main Title Screen.  This dynamic text field is autosizes the font to fit on the text Field";
         var _loc1_:* = new Utility();
         _loc1_.resizeThisTextField(_sdtIntroField,6);
      }
      
      public function parseXML() : *
      {
      }
      
      override public function onInitialize() : *
      {
         setTimeout(onStartGame,100);
      }
      
      public function onRollover(param1:MouseEvent) : void
      {
      }
      
      private function onStartGame(param1:MouseEvent = null) : void
      {
         trace("onStartGame");
         EventManager.getInstance().dispatchEvent(new ProjectEvent("SHOW_GAMEVIEW",{"sSentFrom":"IntroPanel"}));
         super.showMe(false);
      }
      
      private function onLevelXMLFailed(param1:IOErrorEvent) : void
      {
         trace(" can\'t load xml file ");
      }
      
      public function onLevelXmlLoaded(param1:Event) : void
      {
         var _loc2_:* = new Utility();
         var _loc3_:XML = new XML(param1.target.data);
         _loc2_.parseVarsToNewObjects(_loc3_,DataManager.getInstance());
      }
   }
}

