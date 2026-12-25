package com.arkadium.worms.game
{
   import com.arkadium.worms.common.SharedObjectManager;
   import flash.events.MouseEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol333")]
   public class Options_MessageWindow extends MessageWindow
   {
      
      public var _bShowOnStartup:Boolean;
      
      public function Options_MessageWindow()
      {
         super();
      }
      
      public function toggleShowHelp(param1:MouseEvent) : void
      {
         if(_bShowOnStartup)
         {
            _bShowOnStartup = false;
            _smcWindowContent._smcShowOnStartup.removeChild(_smcWindowContent._smcShowOnStartup._sbtShowHelpOn);
            _smcWindowContent._smcShowOnStartup.addChild(_smcWindowContent._smcShowOnStartup._sbtShowHelpOff);
         }
         else
         {
            _bShowOnStartup = true;
            _smcWindowContent._smcShowOnStartup.removeChild(_smcWindowContent._smcShowOnStartup._sbtShowHelpOff);
            _smcWindowContent._smcShowOnStartup.addChild(_smcWindowContent._smcShowOnStartup._sbtShowHelpOn);
         }
         SharedObjectManager.getInstance().saveData("bShowHelpOnStartup",_bShowOnStartup);
      }
      
      override public function initContentWindowOnStartup() : *
      {
         _bShowOnStartup = SharedObjectManager.getInstance().loadData("bShowHelpOnStartup");
         _smcWindowContent._smcShowOnStartup._sbtShowHelpOn.addEventListener(MouseEvent.CLICK,toggleShowHelp);
         _smcWindowContent._smcShowOnStartup._sbtShowHelpOn.addEventListener(MouseEvent.ROLL_OVER,super.onRollover);
         _smcWindowContent._smcShowOnStartup._sbtShowHelpOff.addEventListener(MouseEvent.CLICK,toggleShowHelp);
         _smcWindowContent._smcShowOnStartup._sbtShowHelpOff.addEventListener(MouseEvent.ROLL_OVER,super.onRollover);
         if(_smcWindowContent._smcShowOnStartup.contains(_smcWindowContent._smcShowOnStartup._sbtShowHelpOn))
         {
            _smcWindowContent._smcShowOnStartup.removeChild(_smcWindowContent._smcShowOnStartup._sbtShowHelpOn);
         }
         if(_smcWindowContent._smcShowOnStartup.contains(_smcWindowContent._smcShowOnStartup._sbtShowHelpOff))
         {
            _smcWindowContent._smcShowOnStartup.removeChild(_smcWindowContent._smcShowOnStartup._sbtShowHelpOff);
         }
         if(_bShowOnStartup)
         {
            _smcWindowContent._smcShowOnStartup.addChild(_smcWindowContent._smcShowOnStartup._sbtShowHelpOn);
         }
         else
         {
            _smcWindowContent._smcShowOnStartup.addChild(_smcWindowContent._smcShowOnStartup._sbtShowHelpOff);
         }
         _smcWindowContent._smcSoundBtn.onInitialize(0);
         _smcWindowContent._smcMusicBtn.onInitialize(1);
         _smcWindowContent._sbtClose.addEventListener(MouseEvent.CLICK,okButton);
         _smcWindowContent._sbtClose.addEventListener(MouseEvent.ROLL_OVER,super.onRollover);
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
         _smcWindowContent._sbtClose.removeEventListener(MouseEvent.CLICK,okButton);
         _smcWindowContent._sbtClose.removeEventListener(MouseEvent.ROLL_OVER,super.onRollover);
         _smcWindowContent._smcShowOnStartup._sbtShowHelpOn.removeEventListener(MouseEvent.CLICK,toggleShowHelp);
         _smcWindowContent._smcShowOnStartup._sbtShowHelpOn.removeEventListener(MouseEvent.ROLL_OVER,super.onRollover);
         _smcWindowContent._smcShowOnStartup._sbtShowHelpOff.removeEventListener(MouseEvent.CLICK,toggleShowHelp);
         _smcWindowContent._smcShowOnStartup._sbtShowHelpOff.removeEventListener(MouseEvent.ROLL_OVER,super.onRollover);
         closeWindow();
      }
   }
}

