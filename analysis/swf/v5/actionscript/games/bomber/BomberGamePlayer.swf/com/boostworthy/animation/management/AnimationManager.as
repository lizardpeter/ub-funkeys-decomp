package com.boostworthy.animation.management
{
   import com.boostworthy.animation.BoostworthyAnimation;
   import com.boostworthy.animation.management.types.AlphaAnimation;
   import com.boostworthy.animation.management.types.BlurAnimation;
   import com.boostworthy.animation.management.types.BrightnessAnimation;
   import com.boostworthy.animation.management.types.ColorAnimation;
   import com.boostworthy.animation.management.types.ContrastAnimation;
   import com.boostworthy.animation.management.types.FilterAnimation;
   import com.boostworthy.animation.management.types.FunctionsAnimation;
   import com.boostworthy.animation.management.types.HueAnimation;
   import com.boostworthy.animation.management.types.MoveAnimation;
   import com.boostworthy.animation.management.types.PropertyAnimation;
   import com.boostworthy.animation.management.types.PulseAnimation;
   import com.boostworthy.animation.management.types.RotationAnimation;
   import com.boostworthy.animation.management.types.SaturationAnimation;
   import com.boostworthy.animation.management.types.ScaleAnimation;
   import com.boostworthy.animation.management.types.SizeAnimation;
   import com.boostworthy.core.Global;
   import com.boostworthy.core.IColorable;
   import com.boostworthy.core.IDisposable;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   import flash.geom.ColorTransform;
   
   public class AnimationManager implements IEventDispatcher, IDisposable
   {
      
      protected const DEFAULT_REFRESH_RATE:Number = 10;
      
      protected var m_objFramebuffer:Framebuffer;
      
      protected const DEFAULT_RENDER_METHOD:uint = 2;
      
      protected const DEFAULT_TRANSITION:String = "linear";
      
      public function AnimationManager()
      {
         super();
         init();
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         return m_objFramebuffer.dispatchEvent(param1);
      }
      
      public function size(param1:DisplayObject, param2:Number, param3:Number, param4:Number, param5:String = "linear", param6:uint = 2) : void
      {
         setStageReference(param1);
         m_objFramebuffer.addBufferObject(new SizeAnimation(param1,param2,param3,param4,param5,param6));
      }
      
      public function willTrigger(param1:String) : Boolean
      {
         return m_objFramebuffer.willTrigger(param1);
      }
      
      public function contrast(param1:IColorable, param2:Number, param3:Number, param4:String = "linear", param5:uint = 2) : void
      {
         if(param1 is DisplayObject)
         {
            setStageReference(param1 as DisplayObject);
         }
         m_objFramebuffer.addBufferObject(new ContrastAnimation(param1,param2,param3,param4,param5));
      }
      
      public function scale(param1:DisplayObject, param2:Number, param3:Number, param4:Number, param5:String = "linear", param6:uint = 2) : void
      {
         setStageReference(param1);
         m_objFramebuffer.addBufferObject(new ScaleAnimation(param1,param2,param3,param4,param5,param6));
      }
      
      public function remove(param1:Object) : void
      {
         m_objFramebuffer.removeBufferObject(param1);
      }
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         m_objFramebuffer.addEventListener(param1,param2,param3,param4,param5);
      }
      
      public function brightness(param1:IColorable, param2:Number, param3:Number, param4:String = "linear", param5:uint = 2) : void
      {
         if(param1 is DisplayObject)
         {
            setStageReference(param1 as DisplayObject);
         }
         m_objFramebuffer.addBufferObject(new BrightnessAnimation(param1,param2,param3,param4,param5));
      }
      
      public function saturation(param1:IColorable, param2:Number, param3:Number, param4:String = "linear", param5:uint = 2) : void
      {
         if(param1 is DisplayObject)
         {
            setStageReference(param1 as DisplayObject);
         }
         m_objFramebuffer.addBufferObject(new SaturationAnimation(param1,param2,param3,param4,param5));
      }
      
      public function property(param1:Object, param2:String, param3:Number, param4:Number, param5:String = "linear", param6:uint = 2) : void
      {
         if(param1 is DisplayObject)
         {
            setStageReference(param1 as DisplayObject);
         }
         m_objFramebuffer.addBufferObject(new PropertyAnimation(param1,param2,param3,param4,param5,param6));
      }
      
      protected function init() : void
      {
         BoostworthyAnimation.log();
         m_objFramebuffer = new Framebuffer(DEFAULT_REFRESH_RATE);
      }
      
      public function move(param1:DisplayObject, param2:Number, param3:Number, param4:Number, param5:String = "linear", param6:uint = 2) : void
      {
         setStageReference(param1);
         m_objFramebuffer.addBufferObject(new MoveAnimation(param1,param2,param3,param4,param5,param6));
      }
      
      public function pulse(param1:Object, param2:String, param3:Number, param4:Number, param5:Number, param6:uint = 2) : void
      {
         if(param1 is DisplayObject)
         {
            setStageReference(param1 as DisplayObject);
         }
         m_objFramebuffer.addBufferObject(new PulseAnimation(param1,param2,param3,param4,param5,param6));
      }
      
      public function functions(param1:Object, param2:String, param3:String, param4:Number, param5:Number, param6:String = "linear", param7:uint = 2) : void
      {
         if(param1 is DisplayObject)
         {
            setStageReference(param1 as DisplayObject);
         }
         m_objFramebuffer.addBufferObject(new FunctionsAnimation(param1,param2,param3,param4,param5,param6,param7));
      }
      
      public function alpha(param1:DisplayObject, param2:Number, param3:Number, param4:String = "linear", param5:uint = 2) : void
      {
         setStageReference(param1);
         m_objFramebuffer.addBufferObject(new AlphaAnimation(param1,param2,param3,param4,param5));
      }
      
      public function dispose() : void
      {
         m_objFramebuffer.dispose();
         m_objFramebuffer = null;
      }
      
      public function initColor(param1:DisplayObject, param2:Number) : void
      {
         var _loc3_:ColorTransform = new ColorTransform(0,0,0,1,0,0,0,NaN);
         _loc3_.color = param2;
         param1.transform.colorTransform = _loc3_;
      }
      
      public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         m_objFramebuffer.removeEventListener(param1,param2,param3);
      }
      
      public function color(param1:DisplayObject, param2:Number, param3:Number, param4:String = "linear", param5:uint = 2) : void
      {
         setStageReference(param1);
         m_objFramebuffer.addBufferObject(new ColorAnimation(param1,param2,param3,param4,param5));
      }
      
      public function blur(param1:DisplayObject, param2:Number, param3:Number, param4:Number, param5:Number, param6:String = "linear", param7:uint = 2) : void
      {
         setStageReference(param1);
         m_objFramebuffer.addBufferObject(new BlurAnimation(param1,param2,param3,param4,param5,param6,param7));
      }
      
      protected function setStageReference(param1:DisplayObject) : void
      {
         if(!Global.stage)
         {
            Global.stage = param1.stage;
         }
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         return m_objFramebuffer.hasEventListener(param1);
      }
      
      public function filter(param1:DisplayObject, param2:Class, param3:String, param4:Number, param5:Number, param6:String = "linear", param7:uint = 2) : void
      {
         setStageReference(param1);
         m_objFramebuffer.addBufferObject(new FilterAnimation(param1,param2,param3,param4,param5,param6,param7));
      }
      
      public function removeAll() : void
      {
         m_objFramebuffer.clearBuffer();
      }
      
      public function rotation(param1:DisplayObject, param2:Number, param3:Number, param4:uint = 1, param5:String = "linear", param6:uint = 2) : void
      {
         setStageReference(param1);
         m_objFramebuffer.addBufferObject(new RotationAnimation(param1,param2,param3,param4,param5,param6));
      }
      
      public function hue(param1:IColorable, param2:Number, param3:Number, param4:String = "linear", param5:uint = 2) : void
      {
         if(param1 is DisplayObject)
         {
            setStageReference(param1 as DisplayObject);
         }
         m_objFramebuffer.addBufferObject(new HueAnimation(param1,param2,param3,param4,param5));
      }
   }
}

