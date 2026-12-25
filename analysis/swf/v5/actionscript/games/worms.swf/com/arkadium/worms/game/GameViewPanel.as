package com.arkadium.worms.game
{
   import com.arkadium.worms.common.EventManager;
   import com.arkadium.worms.common.GUIPanel;
   import com.arkadium.worms.common.ProjectEvent;
   import com.arkadium.worms.common.SoundManager;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol360")]
   public class GameViewPanel extends GUIPanel
   {
      
      public var _smcOptionsWindow:Options_MessageWindow;
      
      public var _smcQuitWindow:Quit_MessageWindow;
      
      public var _sbtHelp:SimpleButton;
      
      public var _sbtQuit:SimpleButton;
      
      public var _sbtOptions:SimpleButton;
      
      public var _smcHelpWindow:Help_MessageWindow;
      
      public var _smcGameEngine:GameEngine;
      
      public function GameViewPanel()
      {
         super();
         super.registerPanel(this,"GAMEVIEW_PANEL");
         _sbtQuit.addEventListener(MouseEvent.CLICK,onLaunchQuit);
         _sbtQuit.addEventListener(MouseEvent.ROLL_OVER,onRollover);
         _sbtHelp.addEventListener(MouseEvent.CLICK,onLaunchHelp);
         _sbtHelp.addEventListener(MouseEvent.ROLL_OVER,onRollover);
         _sbtOptions.addEventListener(MouseEvent.CLICK,onLaunchOptions);
         _sbtOptions.addEventListener(MouseEvent.ROLL_OVER,onRollover);
      }
      
      public function closeOptions() : *
      {
         _smcOptionsWindow.gotoAndStopAnimation(1);
      }
      
      public function onLaunchOptions(param1:MouseEvent) : void
      {
         _smcOptionsWindow.showMessage(closeHelp);
      }
      
      override public function onInitialize() : *
      {
         super.showMe(false);
         EventManager.getInstance().addEventListener("SHOW_GAMEVIEW",startGameView);
      }
      
      public function onRollover(param1:MouseEvent) : void
      {
         SoundManager.getInstance().rolloverSndStart();
      }
      
      public function onLaunchHelp(param1:MouseEvent) : void
      {
         _smcHelpWindow.showMessage(closeHelp);
      }
      
      public function showScore() : *
      {
      }
      
      public function closeHelp() : *
      {
         _smcHelpWindow.gotoAndStopAnimation(1);
      }
      
      public function onEndGame() : void
      {
         EventManager.getInstance().dispatchEvent(new ProjectEvent("SHOW_ENDPANEL",{"sSentFrom":"GameViewPanel"}));
         super.showMe(false);
      }
      
      public function onLaunchQuit(param1:MouseEvent) : void
      {
         _smcQuitWindow.showMessage(closeQuit);
         _smcQuitWindow.setQuitFunction(onEndGame);
      }
      
      public function closeQuit() : *
      {
         _smcQuitWindow.gotoAndStopAnimation(1);
      }
      
      public function startGameView(param1:ProjectEvent) : void
      {
         _smcGameEngine.onInitialize(this);
         showScore();
         super.showMe(true);
      }
   }
}

