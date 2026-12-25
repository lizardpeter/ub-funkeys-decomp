package com.arkadium.worms.game.utils
{
   import flash.events.EventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class CTimeout extends EventDispatcher
   {
      
      private static var _timer:Timer;
      
      private static var _aQueue:Array = [];
      
      private static var _nStep:Number = 20;
      
      public function CTimeout()
      {
         super();
      }
      
      public static function timeout(param1:Function, param2:Number, param3:Array = null) : *
      {
         if(_aQueue.length == 0)
         {
            clearTimeout();
            _timer = new Timer(_nStep);
            _timer.addEventListener(TimerEvent.TIMER,onTimer);
            _timer.start();
            _aQueue = [];
         }
         var _loc4_:Object = {
            "counter":0,
            "delay":param2,
            "func":param1,
            "args":param3
         };
         _aQueue.push(_loc4_);
      }
      
      public static function pause(param1:Boolean) : void
      {
         if(_timer)
         {
            if(param1)
            {
               _timer.stop();
            }
            else
            {
               _timer.start();
            }
         }
      }
      
      public static function clearTimeout() : *
      {
         if(_timer)
         {
            _timer.stop();
            _timer.removeEventListener(TimerEvent.TIMER,onTimer);
            _timer = null;
            _aQueue = [];
         }
      }
      
      public static function setStep(param1:Number) : void
      {
         _nStep = param1;
         clearTimeout();
         _timer = new Timer(_nStep);
         _timer.addEventListener(TimerEvent.TIMER,onTimer);
         _timer.start();
      }
      
      private static function onTimer(param1:TimerEvent) : void
      {
         var _loc2_:* = 0;
         while(_loc2_ < _aQueue.length)
         {
            _aQueue[_loc2_].counter += _nStep;
            if(_aQueue[_loc2_].counter >= _aQueue[_loc2_].delay)
            {
               _aQueue[_loc2_].func.apply(null,_aQueue[_loc2_].args);
               _aQueue.splice(_loc2_,1);
               _loc2_--;
            }
            _loc2_++;
         }
         if(_aQueue.length == 0)
         {
            clearTimeout();
         }
      }
   }
}

