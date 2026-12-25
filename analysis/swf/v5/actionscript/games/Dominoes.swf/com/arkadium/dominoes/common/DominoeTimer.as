package com.arkadium.dominoes.common
{
   import com.arkadium.dominoes.Main;
   import com.arkadium.dominoes.audio.Sounds;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   
   public class DominoeTimer extends EventDispatcher
   {
      
      public static const TIME_IS_UP:String = "timeIsUp";
      
      private var _p2Timer:TextField;
      
      private var _p1Timer:TextField;
      
      private var _delay:int = 0;
      
      private var _timer:Timer;
      
      private var _strDisabled:String = ":00";
      
      private var _currentTextField:TextField;
      
      private var _isP1Step:Boolean;
      
      private var _stepTime:int;
      
      public function DominoeTimer($tf1:TextField, $tf2:TextField, $o:Object = null)
      {
         super();
         this._p1Timer = $tf1;
         this._p2Timer = $tf2;
         this._stepTime = $o.stepTime;
         this._timer = new Timer(1000);
         this._timer.addEventListener(TimerEvent.TIMER,this.countDown);
      }
      
      public function stop() : void
      {
         this._timer.removeEventListener(TimerEvent.TIMER,this.countDown);
      }
      
      private function countDown(e:TimerEvent) : void
      {
         if(Main.PAUSE && Main.IS_SINGLE)
         {
            return;
         }
         ++this._delay;
         var dirtyTime:int = this._stepTime - this._delay;
         if(dirtyTime == 0)
         {
            this._timer.stop();
            this._currentTextField.text = this._strDisabled;
            dispatchEvent(new Event(TIME_IS_UP));
            Sounds.instance.timesUp();
            return;
         }
         this._currentTextField.text = this.formatToTime(dirtyTime);
      }
      
      public function startCount($isP1:Boolean) : void
      {
         this._p1Timer.text = this._strDisabled;
         this._p2Timer.text = this._strDisabled;
         this._delay = 0;
         this._currentTextField = $isP1 ? this._p1Timer : this._p2Timer;
         this._timer.reset();
         this._currentTextField.text = this.formatToTime(this._stepTime);
         this._timer.start();
      }
      
      public function reset() : void
      {
         this.stop();
         this._p1Timer.text = this._strDisabled;
         this._p2Timer.text = this._strDisabled;
      }
      
      private function formatToTime($time:int) : String
      {
         var sec:int = $time % 60;
         var min:int = $time / 60;
         return ":" + String(sec);
      }
   }
}

