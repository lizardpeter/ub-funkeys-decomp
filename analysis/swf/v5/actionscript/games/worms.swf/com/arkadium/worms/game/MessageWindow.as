package com.arkadium.worms.game
{
   import com.arkadium.worms.common.ArkMc;
   import com.arkadium.worms.common.SoundManager;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class MessageWindow extends ArkMc
   {
      
      public var _fCallBack:Function;
      
      public var _smcWindowContent:MovieClip;
      
      public function MessageWindow()
      {
         super();
         this.setTriggerEventByName("stopFrame",onStopFrame);
         this.setEndFunction(onKillFrame);
      }
      
      public function initContentWindowOnStartup() : *
      {
         trace("what about this is it calling internal too?");
         _smcWindowContent._sbtOk.addEventListener(MouseEvent.CLICK,okButton);
         _smcWindowContent._sbtOk.addEventListener(MouseEvent.ROLL_OVER,onRollover);
      }
      
      public function setCallBack(param1:Function) : *
      {
         _fCallBack = param1;
      }
      
      public function closeWindow() : *
      {
         playAnimation();
      }
      
      public function showMessage(param1:Function) : *
      {
         trace("is this also call");
         initContentWindowOnStartup();
         _fCallBack = param1;
         this.gotoAndPlayAnimation("playFrame");
      }
      
      public function onStopFrame() : *
      {
         initContentWindowOnStopFrame();
         stopAnimation();
      }
      
      public function okButton(param1:MouseEvent) : void
      {
         _smcWindowContent._sbtOk.removeEventListener(MouseEvent.CLICK,okButton);
         _smcWindowContent._sbtOk.removeEventListener(MouseEvent.ROLL_OVER,onRollover);
         closeWindow();
      }
      
      public function onRollover(param1:MouseEvent) : void
      {
         SoundManager.getInstance().rolloverSndStart();
      }
      
      public function initContentWindowOnStopFrame() : *
      {
      }
      
      public function onKillFrame() : *
      {
         _fCallBack();
         gotoAndStopAnimation(1);
      }
   }
}

