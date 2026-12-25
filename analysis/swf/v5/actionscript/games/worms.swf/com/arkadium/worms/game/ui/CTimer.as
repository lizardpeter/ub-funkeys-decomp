package com.arkadium.worms.game.ui
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol265")]
   public class CTimer extends MovieClip
   {
      
      private var _timer:Timer;
      
      public var _tfTimer:TextField;
      
      private var TIME_IS_OVER:String = "TIME_IS_OVER";
      
      private var _iMaxTimeSecond:int = 300;
      
      private var _iCurrTimeSecond:int = 300;
      
      public function CTimer()
      {
         super();
         _tfTimer.text = " :00";
      }
      
      public function pause() : void
      {
         if(_timer)
         {
            _timer.stop();
         }
      }
      
      public function startCount(param1:Number = 60) : void
      {
         _iCurrTimeSecond = param1;
         if(_timer)
         {
            _timer.stop();
            _timer = null;
         }
         _timer = new Timer(1000);
         _tfTimer.text = " :" + String(_iCurrTimeSecond % 60);
         if(_iCurrTimeSecond == param1)
         {
            _tfTimer.text = " :60";
         }
         _timer.addEventListener(TimerEvent.TIMER,tmr);
         _timer.start();
      }
      
      public function stopCount() : void
      {
         if(_timer)
         {
            _timer.stop();
            _timer = null;
            _tfTimer.text = " :00";
         }
      }
      
      private function tmr(param1:TimerEvent) : *
      {
         var _loc3_:int = int(_iCurrTimeSecond - 1);
         _iCurrTimeSecond = _loc3_;
         if(_iCurrTimeSecond < 0)
         {
            _timer.stop();
            _tfTimer.text = " :00";
            dispatchEvent(new Event(TIME_IS_OVER));
         }
         else
         {
            _tfTimer.text = " :" + String(_iCurrTimeSecond % 60);
         }
      }
      
      public function resume() : void
      {
         if(_timer)
         {
            _timer.start();
         }
      }
   }
}

