package com.arkadium.worms.game
{
   import com.arkadium.worms.common.EventManager;
   import com.arkadium.worms.common.GDGGameEndModule;
   import com.arkadium.worms.common.GUIPanel;
   import com.arkadium.worms.common.ProjectEvent;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol245")]
   public class GameEndPanel extends GUIPanel
   {
      
      public var _smcGameEndModule:GDGGameEndModule;
      
      public var _sbtPlayAgain:SimpleButton;
      
      public var _sdtScore:TextField;
      
      public function GameEndPanel()
      {
         super();
         super.registerPanel(this,"GAMEEND_PANEL");
         _sbtPlayAgain.addEventListener(MouseEvent.CLICK,onPlayAgain);
      }
      
      private function startEndPanel(param1:ProjectEvent) : void
      {
         _sdtScore.text = DataManager.getInstance()._nScore.toString();
         _smcGameEndModule.showGameEnd(DataManager.getInstance()._nScore);
         super.showMe(true);
      }
      
      public function onPlayAgain(param1:MouseEvent) : void
      {
         playAgain();
      }
      
      public function playAgain() : *
      {
         trace("delete cdm");
         DataManager.getInstance().deleteInstance();
         super.showMe(false);
         EventManager.getInstance().dispatchEvent(new ProjectEvent("RETURN_TO_INTRO",{"sSentFrom":"GameEndPanel"}));
      }
      
      override public function onInitialize() : *
      {
         EventManager.getInstance().addEventListener("SHOW_ENDPANEL",startEndPanel);
         _smcGameEndModule.onInitialize(true,"config.txt",playAgain);
      }
   }
}

