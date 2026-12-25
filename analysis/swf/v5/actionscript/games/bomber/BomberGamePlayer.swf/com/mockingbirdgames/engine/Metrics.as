package com.mockingbirdgames.engine
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class Metrics
   {
      
      private var timer:Timer;
      
      private var lastReportTime:int = 0;
      
      private var numEnterFrames:int = 0;
      
      public function Metrics(param1:DisplayObject)
      {
         super();
         param1.addEventListener(Event.ENTER_FRAME,handleEnterFrame);
         timer = new Timer(5000,0);
         timer.addEventListener(TimerEvent.TIMER,handleTimer);
         timer.start();
      }
      
      private function handleTimer(param1:TimerEvent) : void
      {
         var _loc2_:int = getTimer();
         var _loc3_:int = _loc2_ - lastReportTime;
         lastReportTime = _loc2_;
         var _loc4_:Number = numEnterFrames / (_loc3_ / 1000);
         numEnterFrames = 0;
         trace("----- metrics -----","fps:",_loc4_.toFixed(1));
      }
      
      private function handleEnterFrame(param1:Event) : void
      {
         var _loc3_:int = int(numEnterFrames + 1);
         numEnterFrames = _loc3_;
      }
   }
}

