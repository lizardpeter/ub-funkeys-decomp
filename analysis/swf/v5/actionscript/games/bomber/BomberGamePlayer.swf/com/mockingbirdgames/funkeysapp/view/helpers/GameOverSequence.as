package com.mockingbirdgames.funkeysapp.view.helpers
{
   import com.mockingbirdgames.engine.GameEngine;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class GameOverSequence extends Sprite
   {
      
      private var gameOverMovie:MovieClip;
      
      private var timer:Timer;
      
      public function GameOverSequence(param1:MovieClip)
      {
         super();
         if(param1)
         {
            gameOverMovie = param1;
            addChild(gameOverMovie);
         }
      }
      
      private function doTimerComplete(param1:TimerEvent) : void
      {
         timer.removeEventListener(TimerEvent.TIMER,doTimer);
         timer.removeEventListener(TimerEvent.TIMER_COMPLETE,doTimerComplete);
      }
      
      private function doTimer(param1:TimerEvent) : void
      {
         if(gameOverMovie)
         {
            gameOverMovie.nextFrame();
         }
      }
      
      public function play(param1:GameEngine) : void
      {
         if(Boolean(gameOverMovie) && Boolean(param1))
         {
            param1.gameView.addChild(this);
            gameOverMovie.gotoAndStop(0);
            timer = new Timer(1000 / gameOverMovie.loaderInfo.frameRate,gameOverMovie.totalFrames);
            timer.addEventListener(TimerEvent.TIMER,doTimer);
            timer.addEventListener(TimerEvent.TIMER_COMPLETE,doTimerComplete);
            timer.start();
         }
      }
      
      public function reset() : void
      {
         if(timer)
         {
            timer.stop();
         }
         timer = null;
         if(parent)
         {
            parent.removeChild(this);
         }
      }
   }
}

