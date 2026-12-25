package com.arkadium.worms.game
{
   import flash.events.MouseEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol310")]
   public class Quit_MessageWindow extends MessageWindow
   {
      
      public var _fCallBack2:Function;
      
      public function Quit_MessageWindow()
      {
         super();
      }
      
      public function yesButton(param1:MouseEvent) : void
      {
         super.setCallBack(_fCallBack2);
         okButton(param1);
      }
      
      override public function initContentWindowOnStartup() : *
      {
         _smcWindowContent._sbtYes.addEventListener(MouseEvent.CLICK,yesButton);
         _smcWindowContent._sbtYes.addEventListener(MouseEvent.ROLL_OVER,super.onRollover);
         _smcWindowContent._sbtNo.addEventListener(MouseEvent.CLICK,okButton);
         _smcWindowContent._sbtNo.addEventListener(MouseEvent.ROLL_OVER,super.onRollover);
      }
      
      public function setQuitFunction(param1:Function) : *
      {
         _fCallBack2 = param1;
      }
      
      override public function showMessage(param1:Function) : *
      {
         initContentWindowOnStartup();
         super.showMessage(param1);
      }
      
      override public function onStopFrame() : *
      {
         super.onStopFrame();
      }
      
      override public function okButton(param1:MouseEvent) : void
      {
         _smcWindowContent._sbtYes.removeEventListener(MouseEvent.CLICK,yesButton);
         _smcWindowContent._sbtYes.removeEventListener(MouseEvent.ROLL_OVER,super.onRollover);
         _smcWindowContent._sbtNo.removeEventListener(MouseEvent.CLICK,okButton);
         _smcWindowContent._sbtNo.removeEventListener(MouseEvent.ROLL_OVER,super.onRollover);
         closeWindow();
      }
   }
}

