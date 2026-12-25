package com.arkadium.worms.game
{
   import com.arkadium.worms.common.SharedObjectManager;
   import flash.events.MouseEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol359")]
   public class Help_MessageWindow extends MessageWindow
   {
      
      public var _nCurrentPage:*;
      
      public var _bShowOnStartup:Boolean;
      
      public function Help_MessageWindow()
      {
         super();
         _smcWindowContent.stop();
      }
      
      public function goNext(param1:MouseEvent) : void
      {
         var _loc3_:Number = _nCurrentPage + 1;
         _nCurrentPage = _loc3_;
         _smcWindowContent.gotoAndStop("HelpPage" + _nCurrentPage);
      }
      
      override public function initContentWindowOnStartup() : *
      {
         _bShowOnStartup = SharedObjectManager.getInstance().loadData("bShowHelpOnStartup");
         addBtnListners();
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
      }
      
      override public function showMessage(param1:Function) : *
      {
         _nCurrentPage = 1;
         _smcWindowContent.gotoAndStop("HelpPage" + _nCurrentPage);
         super.showMessage(param1);
      }
      
      override public function onStopFrame() : *
      {
         super.onStopFrame();
      }
      
      override public function okButton(param1:MouseEvent) : void
      {
         removeBtnListners();
         closeWindow();
      }
      
      public function addBtnListners() : *
      {
         _smcWindowContent._sbtClose.addEventListener(MouseEvent.CLICK,okButton);
         _smcWindowContent._sbtClose.addEventListener(MouseEvent.ROLL_OVER,super.onRollover);
         _smcWindowContent._smcShowOnStartup._sbtShowHelpOn.addEventListener(MouseEvent.CLICK,toggleShowHelp);
         _smcWindowContent._smcShowOnStartup._sbtShowHelpOn.addEventListener(MouseEvent.ROLL_OVER,super.onRollover);
         _smcWindowContent._smcShowOnStartup._sbtShowHelpOff.addEventListener(MouseEvent.CLICK,toggleShowHelp);
         _smcWindowContent._smcShowOnStartup._sbtShowHelpOff.addEventListener(MouseEvent.ROLL_OVER,super.onRollover);
         _smcWindowContent._sbtNext.addEventListener(MouseEvent.CLICK,goNext);
         _smcWindowContent._sbtNext.addEventListener(MouseEvent.ROLL_OVER,super.onRollover);
         _smcWindowContent._sbtPrev.addEventListener(MouseEvent.CLICK,goPrev);
         _smcWindowContent._sbtPrev.addEventListener(MouseEvent.ROLL_OVER,super.onRollover);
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
      
      public function removeBtnListners() : *
      {
         _smcWindowContent._sbtClose.removeEventListener(MouseEvent.CLICK,okButton);
         _smcWindowContent._sbtClose.removeEventListener(MouseEvent.ROLL_OVER,super.onRollover);
         _smcWindowContent._smcShowOnStartup._sbtShowHelpOn.removeEventListener(MouseEvent.CLICK,toggleShowHelp);
         _smcWindowContent._smcShowOnStartup._sbtShowHelpOn.removeEventListener(MouseEvent.ROLL_OVER,super.onRollover);
         _smcWindowContent._smcShowOnStartup._sbtShowHelpOff.removeEventListener(MouseEvent.CLICK,toggleShowHelp);
         _smcWindowContent._smcShowOnStartup._sbtShowHelpOff.removeEventListener(MouseEvent.ROLL_OVER,super.onRollover);
         _smcWindowContent._sbtNext.removeEventListener(MouseEvent.CLICK,goNext);
         _smcWindowContent._sbtNext.removeEventListener(MouseEvent.ROLL_OVER,super.onRollover);
         _smcWindowContent._sbtPrev.removeEventListener(MouseEvent.CLICK,goPrev);
         _smcWindowContent._sbtPrev.removeEventListener(MouseEvent.ROLL_OVER,super.onRollover);
      }
      
      public function goPrev(param1:MouseEvent) : void
      {
         var _loc3_:Number = _nCurrentPage - 1;
         _nCurrentPage = _loc3_;
         _smcWindowContent.gotoAndStop("HelpPage" + _nCurrentPage);
      }
   }
}

