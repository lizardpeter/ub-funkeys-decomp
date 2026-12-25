package com.boostworthy.animation.management
{
   import com.boostworthy.animation.BoostworthyAnimation;
   import com.boostworthy.animation.management.types.abstract.IAnimation;
   import com.boostworthy.animation.rendering.RenderMethod;
   import com.boostworthy.animation.rendering.Renderer;
   import com.boostworthy.core.IDisposable;
   import com.boostworthy.events.AnimationEvent;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.TimerEvent;
   
   public class Framebuffer extends EventDispatcher implements IDisposable
   {
      
      protected var m_objBufferEF:Buffer;
      
      protected var m_objRenderer:Renderer;
      
      protected var m_objBufferT:Buffer;
      
      public function Framebuffer(param1:Number)
      {
         super();
         init(param1);
      }
      
      public function addBufferObject(param1:IAnimation) : void
      {
         removeAnimationByProperty(param1.target,param1.property);
         dispatchEvent(new AnimationEvent(AnimationEvent.START,param1.target,param1.property));
         if(param1.method == RenderMethod.ENTER_FRAME)
         {
            m_objBufferEF.add(param1);
            m_objRenderer.start(RenderMethod.ENTER_FRAME);
         }
         else if(param1.method == RenderMethod.TIMER)
         {
            m_objBufferT.add(param1);
            m_objRenderer.start(RenderMethod.TIMER);
         }
      }
      
      protected function removeAnimation(param1:IAnimation) : void
      {
         if(param1.method == RenderMethod.ENTER_FRAME)
         {
            m_objBufferEF.remove(param1);
            checkBufferLengthEF();
         }
         else if(param1.method == RenderMethod.TIMER)
         {
            m_objBufferT.remove(param1);
            checkBufferLengthT();
         }
      }
      
      public function removeBufferObject(param1:Object) : void
      {
         removeAnimationByObject(param1);
      }
      
      protected function removeAnimationByObject(param1:Object) : void
      {
         m_objBufferEF.removeByTarget(param1);
         checkBufferLengthEF();
         m_objBufferT.removeByTarget(param1);
         checkBufferLengthT();
      }
      
      protected function onAnimationStop(param1:AnimationEvent) : void
      {
         dispatchEvent(new AnimationEvent(AnimationEvent.STOP,param1.animTarget,param1.animProperty));
      }
      
      public function clearBuffer() : void
      {
         m_objRenderer.stopAll();
         m_objBufferEF.clear();
         m_objBufferT.clear();
      }
      
      public function dispose() : void
      {
         m_objBufferEF.removeEventListener(AnimationEvent.START,onAnimationStart);
         m_objBufferEF.removeEventListener(AnimationEvent.CHANGE,onAnimationChange);
         m_objBufferEF.removeEventListener(AnimationEvent.STOP,onAnimationStop);
         m_objBufferEF.removeEventListener(AnimationEvent.FINISH,onAnimationFinish);
         m_objBufferT.removeEventListener(AnimationEvent.START,onAnimationStart);
         m_objBufferT.removeEventListener(AnimationEvent.CHANGE,onAnimationChange);
         m_objBufferT.removeEventListener(AnimationEvent.STOP,onAnimationStop);
         m_objBufferT.removeEventListener(AnimationEvent.FINISH,onAnimationFinish);
         m_objBufferEF.dispose();
         m_objBufferT.dispose();
         m_objRenderer.dispose();
         m_objBufferEF = null;
         m_objBufferT = null;
         m_objRenderer = null;
      }
      
      protected function checkBufferLengthEF() : void
      {
         if(!m_objBufferEF.length)
         {
            m_objRenderer.stop(RenderMethod.ENTER_FRAME);
         }
      }
      
      protected function init(param1:Number) : void
      {
         BoostworthyAnimation.log();
         m_objBufferEF = new Buffer();
         m_objBufferT = new Buffer();
         m_objRenderer = new Renderer(onRenderEF,onRenderT,param1);
         m_objBufferEF.addEventListener(AnimationEvent.START,onAnimationStart);
         m_objBufferEF.addEventListener(AnimationEvent.CHANGE,onAnimationChange);
         m_objBufferEF.addEventListener(AnimationEvent.STOP,onAnimationStop);
         m_objBufferEF.addEventListener(AnimationEvent.FINISH,onAnimationFinish);
         m_objBufferT.addEventListener(AnimationEvent.START,onAnimationStart);
         m_objBufferT.addEventListener(AnimationEvent.CHANGE,onAnimationChange);
         m_objBufferT.addEventListener(AnimationEvent.STOP,onAnimationStop);
         m_objBufferT.addEventListener(AnimationEvent.FINISH,onAnimationFinish);
      }
      
      protected function onAnimationChange(param1:AnimationEvent) : void
      {
         dispatchEvent(new AnimationEvent(AnimationEvent.CHANGE,param1.animTarget,param1.animProperty));
      }
      
      protected function onRenderEF(param1:Event) : void
      {
         m_objBufferEF.render();
         checkBufferLengthEF();
      }
      
      protected function onAnimationFinish(param1:AnimationEvent) : void
      {
         dispatchEvent(new AnimationEvent(AnimationEvent.FINISH,param1.animTarget,param1.animProperty));
      }
      
      protected function checkBufferLengthT() : void
      {
         if(!m_objBufferT.length)
         {
            m_objRenderer.stop(RenderMethod.TIMER);
         }
      }
      
      protected function removeAnimationByProperty(param1:Object, param2:String) : void
      {
         m_objBufferEF.removeByProperty(param1,param2);
         checkBufferLengthEF();
         m_objBufferT.removeByProperty(param1,param2);
         checkBufferLengthT();
      }
      
      protected function onAnimationStart(param1:AnimationEvent) : void
      {
         dispatchEvent(new AnimationEvent(AnimationEvent.START,param1.animTarget,param1.animProperty));
      }
      
      protected function onRenderT(param1:TimerEvent) : void
      {
         m_objBufferT.render();
         param1.updateAfterEvent();
         checkBufferLengthT();
      }
   }
}

