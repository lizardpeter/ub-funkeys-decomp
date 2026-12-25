package com.arkadium.worms.game
{
   import com.arkadium.worms.common.EventManager;
   import com.arkadium.worms.common.ProjectEvent;
   import com.arkadium.worms.common.SoundManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class SoundBtnToggle extends MovieClip
   {
      
      public var _sbtTurnSoundOff:SimpleButton;
      
      public var _sbtTurnSoundOn:SimpleButton;
      
      private var _nSoundType:Number;
      
      private var _fCurrentWaitingEvent:Function;
      
      public function SoundBtnToggle()
      {
         super();
         _sbtTurnSoundOff.addEventListener(MouseEvent.MOUSE_UP,pressSoundBtn);
         _sbtTurnSoundOn.addEventListener(MouseEvent.MOUSE_UP,pressSoundBtn);
         _sbtTurnSoundOff.addEventListener(MouseEvent.MOUSE_OVER,onRollover);
         _sbtTurnSoundOn.addEventListener(MouseEvent.MOUSE_OVER,onRollover);
      }
      
      public function onSetBtnStateOn(param1:ProjectEvent) : void
      {
         if(param1._oMessage._nSoundType == _nSoundType)
         {
            setBtnStateOn();
         }
      }
      
      public function onInitialize(param1:Number) : void
      {
         if(contains(_sbtTurnSoundOn))
         {
            removeChild(_sbtTurnSoundOn);
         }
         if(contains(_sbtTurnSoundOff))
         {
            removeChild(_sbtTurnSoundOff);
         }
         _nSoundType = param1;
         if(SoundManager.getInstance().getSoundTypeState(param1) == false)
         {
            setBtnStateOff();
         }
         else
         {
            setBtnStateOn();
         }
      }
      
      public function onRollover(param1:MouseEvent) : void
      {
         SoundManager.getInstance().rolloverSndStart();
      }
      
      private function pressSoundBtn(param1:Event) : void
      {
         SoundManager.getInstance().toggleSoundType(_nSoundType);
         SoundManager.getInstance().clickSndStart();
      }
      
      public function setBtnStateOff() : void
      {
         if(_fCurrentWaitingEvent != null)
         {
            EventManager.getInstance().removeEventListener("TURN_SOUND_OFF",_fCurrentWaitingEvent);
            if(contains(_sbtTurnSoundOff))
            {
               removeChild(_sbtTurnSoundOff);
            }
         }
         addChild(_sbtTurnSoundOn);
         EventManager.getInstance().addEventListener("TURN_SOUND_ON",onSetBtnStateOn);
         _fCurrentWaitingEvent = onSetBtnStateOff;
      }
      
      public function onSetBtnStateOff(param1:ProjectEvent) : void
      {
         if(param1._oMessage._nSoundType == _nSoundType)
         {
            setBtnStateOff();
         }
      }
      
      public function setBtnStateOn() : void
      {
         if(_fCurrentWaitingEvent != null)
         {
            EventManager.getInstance().removeEventListener("TURN_SOUND_ON",_fCurrentWaitingEvent);
            if(contains(_sbtTurnSoundOn))
            {
               removeChild(_sbtTurnSoundOn);
            }
         }
         addChild(_sbtTurnSoundOff);
         EventManager.getInstance().addEventListener("TURN_SOUND_OFF",onSetBtnStateOff);
         _fCurrentWaitingEvent = onSetBtnStateOn;
      }
   }
}

