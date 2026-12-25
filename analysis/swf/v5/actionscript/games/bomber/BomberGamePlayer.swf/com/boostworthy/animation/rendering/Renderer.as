package com.boostworthy.animation.rendering
{
   import com.boostworthy.core.Global;
   import com.boostworthy.core.IDisposable;
   import com.boostworthy.utils.logger.ILog;
   import com.boostworthy.utils.logger.LogFactory;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class Renderer extends EventDispatcher implements IDisposable
   {
      
      protected var m_objTimer:Timer;
      
      protected var m_fncOnTimer:Function;
      
      protected var m_objStage:Stage;
      
      protected var m_fncOnEnterFrame:Function;
      
      protected var m_objLog:ILog;
      
      public function Renderer(param1:Function, param2:Function, param3:Number)
      {
         super();
         if(param1 != null)
         {
            m_fncOnEnterFrame = param1;
            m_objStage = Global.stage;
         }
         if(param2 != null)
         {
            m_fncOnTimer = param2;
            m_objTimer = new Timer(param3,0);
            m_objTimer.addEventListener(TimerEvent.TIMER,m_fncOnTimer);
         }
         m_objLog = LogFactory.getInstance().getLog("Renderer");
      }
      
      public function start(param1:Number) : void
      {
         if(param1 == RenderMethod.ENTER_FRAME)
         {
            startEnterFrame();
         }
         else if(param1 == RenderMethod.TIMER)
         {
            startTimer();
         }
      }
      
      protected function startTimer() : void
      {
         m_objTimer.start();
      }
      
      public function startAll() : void
      {
         startEnterFrame();
         startTimer();
      }
      
      public function stop(param1:Number) : void
      {
         if(param1 == RenderMethod.ENTER_FRAME)
         {
            stopEnterFrame();
         }
         else if(param1 == RenderMethod.TIMER)
         {
            stopTimer();
         }
      }
      
      protected function stopTimer() : void
      {
         m_objTimer.stop();
      }
      
      public function stopAll() : void
      {
         stopEnterFrame();
         stopTimer();
      }
      
      protected function startEnterFrame() : void
      {
         if(!m_objStage)
         {
            m_objStage = Global.stage;
         }
         if(m_objStage)
         {
            m_objStage.addEventListener(Event.ENTER_FRAME,m_fncOnEnterFrame);
         }
         else
         {
            m_objLog.warning("startEnterFrame :: Unable to add a listener to the enter frame event because a global stage reference does not exist.");
         }
      }
      
      protected function stopEnterFrame() : void
      {
         if(m_objStage)
         {
            m_objStage.removeEventListener(Event.ENTER_FRAME,m_fncOnEnterFrame);
         }
      }
      
      public function dispose() : void
      {
         if(m_fncOnEnterFrame != null && m_objStage != null)
         {
            m_objStage.removeEventListener(Event.ENTER_FRAME,m_fncOnEnterFrame);
         }
         if(m_objTimer != null)
         {
            m_objTimer.removeEventListener(TimerEvent.TIMER,m_fncOnTimer);
         }
         m_fncOnEnterFrame = null;
         m_objTimer = null;
         m_fncOnTimer = null;
         m_objStage = null;
      }
   }
}

